<?php
Flight::route('/', function () {
    Flight::render('partials/header', [], 'header');
    Flight::render('partials/footer', [], 'footer');
    Flight::render('home', [], 'contenu');
    Flight::render('layout', ['titre' => 'Accueil']);
});

Flight::route('/produits', function () {
    Flight::render('partials/header', [], 'header');
    Flight::render('partials/footer', [], 'footer');
    Flight::render('products', ['produits' => []], 'contenu');
    Flight::render('layout', ['titre' => 'Produits']);
});