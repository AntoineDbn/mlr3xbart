#' @import mlr3
#' @import mlr3misc
#' @import paradox
#' @import R6
#' @import XBART
NULL
#' @title Regression XBART Learner
#' @name mlr_learners_regr.xbart
#' @description Accelerated BART regression.
#' @export
LearnerRegrXBART = R6::R6Class("LearnerRegrXBART",
                               inherit = mlr3::LearnerRegr,
                               public = list(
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
                                   pars = self$param_set$get_values(tags = "train")
                                   data = task$data()
                                   X = as.matrix(data[, task$feature_names, with = FALSE])
                                   y = as.matrix(data[[task$target_names]])
                                   
                                   # Appel à XBART avec gestion des paramètres manquants
                                   mlr3misc::invoke(XBART::XBART, 
                                                    X = X, 
                                                    y = y, 
                                                    num_sweeps = pars$num_sweeps %||% 40,
                                                    num_trees = pars$num_trees %||% 100,
                                                    .args = pars)
                                 },
                                 
                                 .predict = function(task) {
                                   X = as.matrix(task$data(cols = task$feature_names))
                                   # predict sur un objet XBART renvoie une liste/matrice de yhats
                                   preds = predict(self$model, X)
                                   
                                   # mlr3 attend un vecteur de moyennes pour la régression
                                   # On fait la moyenne sur les sweeps (colonnes)
                                   response = rowMeans(preds)
                                   
                                   list(response = response)
                                 }
                               )
)