test_that("train and predict work for regr.xbart", {
  # On s'assure que mlr3 est disponible pour le test
  requireNamespace("mlr3", quietly = TRUE)
  
  # On utilise mlr3:: pour être sûr que R trouve la fonction
  learner = mlr3::lrn("regr.xbart")
  task = mlr3::tsk("mtcars")
  
  # Vérifie que l'entraînement fonctionne
  expect_error(learner$train(task), NA)
  
  # Vérifie la prédiction
  p = learner$predict(task)
  
  expect_s3_class(p, "PredictionRegr")
  expect_type(p$response, "double")
  expect_equal(length(p$response), task$nrow)
})

