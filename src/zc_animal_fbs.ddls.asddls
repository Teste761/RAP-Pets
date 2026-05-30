@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS de Projeção de Animais'
@Metadata.allowExtensions: true
define root view entity ZC_ANIMAL_FBS as projection on ZI_ANIMAL_FBS as Animal
{
    key Id,
    Nome,
    Idade,
    Especie,
    Sexo
}
