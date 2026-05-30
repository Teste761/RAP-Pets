@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS Interface de Animais'
define root view entity ZI_ANIMAL_FBS as select from zanimal_fbs
{
    @EndUserText.label: 'ID'
    key id as Id,
    @EndUserText.label: 'Nome'
    nome as Nome,
    @EndUserText.label: 'Idade'
    idade as Idade,
    @EndUserText.label: 'Espécie'
    especie as Especie,
    @EndUserText.label: 'Sexo'
    sexo as Sexo
}
