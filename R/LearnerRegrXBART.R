#' @import mlr3
#' @import mlr3misc
#' @import paradox
#' @import R6
#' @import XBART
NULL

#' @title Regression XBART Learner
#' @name mlr_learners_regr.xbart
#' @description
#' Accelerated BART (XBART) regression learner.
#' Calls [XBART::XBART] from the 'XBART' package.
#'
#' @export
LearnerRegrXBART = R6::R6Class("LearnerRegrXBART",
                               inherit = mlr3::LearnerRegr,
                               public = list(
                                 #' @description
                                 #' Creates a new instance of this [R6][R6::R6Class] class.
                                 initialize = function() {
                                   ps = paradox::ps(
                                     num_sweeps = paradox::p_int(lower = 1, default = 40, tags = "train"),
                                     num_trees  = paradox::p_int(lower = 1, default = 100, tags = "train"),
                                     alpha      = paradox::p_dbl(lower = 0, upper = 1, default = 0.95, tags = "train"),
                                     beta       = paradox::p_dbl(lower = 0, default = 1.25, tags = "train")
                                   )
                                   
                                   super$initialize(
                                     id = "regr.xbart",
                                     packages = "XBART",
                                     feature_types = c("integer", "numeric"),
                                     predict_types = "response",
                                     param_set = ps
                                   )
                                 }
                               ),
                               
                               private = list(
                                 .train = function(task) {
                                   # On récupère toutes les valeurs des paramètres validées par paradox [cite: 927, 960]
                                   pars = self$param_set$get_values(tags = "train")
                                   
                                   # Préparation des données matricielles [cite: 958]
                                   data = task$data()
                                   X = as.matrix(data[, task$feature_names, with = FALSE])
                                   y = as.matrix(data[[task$target_names]])
                                   
                                   # On utilise invoke sans répéter num_trees ou num_sweeps séparément
                                   # car ils sont déjà inclus dans la liste 'pars' [cite: 966]
                                   mlr3misc::invoke(XBART::XBART, 
                                                    X = X, 
                                                    y = y, 
                                                    .args = pars)
                                 },
                                 
                                 .predict = function(task) {
                                   X = as.matrix(task$data(cols = task$feature_names))
                                   preds = predict(self$model, X)
                                   response = rowMeans(preds)
                                   
                                   list(response = response)
                                 }
                               )
)