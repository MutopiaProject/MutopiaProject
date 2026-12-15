-- Composers of the archive, one entry each.  The key of an entry is the
-- directory of the composer under ftp/, and "make check-composers" fails
-- when a directory of a piece has no entry here.  site/catalog.jq writes
-- the name that the website shows from the entry: the name, the real name
-- in parentheses, and the dates in parentheses.  Composer.dhall defines
-- the types of the entries and the helpers lived and living, which write
-- most of them.  A year carries a sign, as in +1685.
let types = ./Composer.dhall

let Composer = types.Composer

let Life = types.Life

let Year = types.Year

let Active = types.Active

let lived = types.lived

let living = types.living

in  { AbtF = lived "F. Abt" +1819 +1885
    , AdamA = lived "A. Adam" +1803 +1856
    , AdamsS = lived "S. Adams" +1844 +1913
    , AguadoD = lived "D. Aguado" +1784 +1849
    , AlbenizIMF = lived "I. M. F. Albéniz" +1860 +1909
    , AlkanCV = lived "C.-V. Alkan" +1813 +1888
    , AllegriG = Composer::{
      , name = "G. Allegri"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1582), died = Some (Year.Exact +1652) }
      }
    , AlyabyevA = lived "A. Alyabyev" +1787 +1851
    , AmendolaA = Composer::{
      , name = "A. Amendola"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , AndreJ = lived "J. André" +1741 +1799
    , ArbanJB = lived "J.-B. Arban" +1825 +1889
    , ArbeauT = lived "T. Arbeau" +1519 +1595
    , ArchangelskyA = lived "A. Archangelsky" +1846 +1924
    , AriostiOA = lived "O. A. Ariosti" +1666 +1729
    , ArneT = lived "T. Arne" +1710 +1788
    , AscherJ = lived "J. Ascher" +1829 +1869
    , BachCPE = lived "C. P. E. Bach" +1714 +1788
    , BachJS = lived "J. S. Bach" +1685 +1750
    , BainJLM = Composer::{
      , name = "J. L. M. Bain"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1840), died = Some (Year.Exact +1925) }
      }
    , BaltzarT = Composer::{
      , name = "T. Baltzar"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1631), died = Some (Year.Exact +1663) }
      }
    , BanchieriA = Composer::{
      , name = "A. Banchieri"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1567), died = Some (Year.Exact +1634) }
      }
    , BanisterJ = Composer::{
      , name = "J. Banister"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1624), died = Some (Year.Exact +1679) }
      }
    , BanksJK = living "J. K. Banks" +1987
    , BarbellaE = lived "E. Barbella" +1718 +1777
    , BartokB = lived "B. Bartók" +1881 +1945
    , BeethovenLv = lived "L. V. Beethoven" +1770 +1827
    , BehrF = lived "F. Behr" +1837 +1898
    , BendaJA = lived "J. A. Benda" +1722 +1795
    , BenoitP = lived "P. Benoit" +1834 +1901
    , BishopHR = lived "H. R. Bishop" +1786 +1855
    , BizetG = lived "G. Bizet" +1838 +1875
    , BlakeB = lived "B. Blake" +1751 +1827
    , BlissPP = lived "P. P. Bliss" +1838 +1876
    , BlumenthalJ = lived "J. Blumenthal" +1829 +1908
    , BoismortierJBd = lived "J. B. de Boismortier" +1689 +1755
    , BortnianskyD = lived "D. Bortniansky" +1751 +1825
    , BourgeoisL = Composer::{
      , name = "L. Bourgeois"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1510), died = Some (Year.Exact +1560) }
      }
    , BradburyWB = lived "W. B. Bradbury" +1816 +1868
    , BrahmsJ = lived "J. Brahms" +1833 +1897
    , BreyC = living "C. Brey" +1954
    , BrownCJ = lived "C. J. Brown" +1947 +2016
    , BruchM = lived "M. Bruch" +1838 +1920
    , BrucknerA = lived "A. Bruckner" +1824 +1896
    , BurgmullerJFF = lived "J. F. F. Burgmüller" +1806 +1874
    , BurnsD = living "D. Burns" +1959
    , BuxtehudeD = Composer::{
      , name = "D. Buxtehude"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1637), died = Some (Year.Exact +1707) }
      }
    , CarcassiM = lived "M. Carcassi" +1792 +1853
    , CareyH = Composer::{
      , name = "H. Carey"
      , life =
          Life.Dates
            { born = Some (Year.Uncertain +1687)
            , died = Some (Year.Exact +1743)
            }
      }
    , CarulliF = lived "F. Carulli" +1770 +1841
    , CaudiosoD = Composer::{
      , name = "D. Caudioso"
      , life = Life.Dates { born = Some (Year.Century +17), died = None Year }
      }
    , CavalliniE = lived "E. Cavallini" +1807 +1874
    , CecereC = lived "C. Cecere" +1706 +1761
    , CeresiniG = lived "G. Ceresini" +1584 +1659
    , ChabrierEA = lived "E. A. Chabrier" +1841 +1894
    , CharpentierMA = lived "M.-A. Charpentier" +1643 +1704
    , ChopinFF = lived "F. F. Chopin" +1810 +1849
    , Claribel = Composer::{
      , name = "Claribel"
      , realName = Some "C. A. Barnard"
      , life =
          Life.Dates
            { born = Some (Year.Exact +1830), died = Some (Year.Exact +1869) }
      }
    , ClarkFS = lived "F. S. Clark" +1840 +1883
    , ClementiM = lived "M. Clementi" +1752 +1832
    , CocchiG = lived "G. Cocchi" +1712 +1796
    , ComeauO = lived "O. Comeau" +1924 +1971
    , CorelliA = lived "A. Corelli" +1653 +1713
    , CorneliusP = lived "P. Cornelius" +1824 +1874
    , CosteN = lived "N. Coste" +1805 +1883
    , CouperinF = lived "F. Couperin" +1668 +1733
    , CroftW = lived "W. Croft" +1678 +1727
    , CrottiA = Composer::{
      , name = "Arcangelo Crotti"
      , life =
          Life.Dates
            { born = Some (Year.Century +15), died = Some (Year.Exact +1606) }
      }
    , CrugerJ = lived "J. Cruger" +1598 +1662
    , CzernyC = lived "C. Czerny" +1791 +1857
    , DandrieuJ = lived "J.-F. Dandrieu" +1681 +1738
    , DebussyC = lived "C. Debussy" +1862 +1918
    , DelmetP = lived "P. Delmet" +1862 +1904
    , DevienneF = lived "F. Devienne" +1759 +1803
    , DiabelliA = lived "A. Diabelli" +1781 +1858
    , DickinsonCJ = lived "C. J. Dickinson" +1822 +1883
    , DoaneWH = lived "W. H. Doane" +1832 +1915
    , DonizettiG = lived "G. Donizetti" +1797 +1848
    , DoonanSC = living "S. C. Doonan" +1952
    , DowlandJ = lived "J. Dowland" +1563 +1626
    , DubuqueA = lived "Alexandre Dubuque" +1812 +1898
    , DukasP = lived "P. Dukas" +1865 +1935
    , DussekJL = lived "J. L. Dussek" +1760 +1812
    , DuyseFv = lived "F. Van Duyse" +1843 +1910
    , DvorakA = lived "A. Dvořák" +1841 +1904
    , DykesJB = lived "J. B. Dykes" +1823 +1876
    , EcclesH = lived "H. Eccles" +1670 +1742
    , ElgarE = lived "E. Elgar" +1857 +1934
    , EllorJ = lived "J. Ellor" +1819 +1899
    , ElveyGJ = lived "G. J. Elvey" +1816 +1893
    , EmmettDD = lived "D. D. Emmett" +1815 +1904
    , FarinelM = lived "M. Farinel" +1649 +1726
    , FaureG = lived "G. Fauré" +1845 +1924
    , FieldJ = lived "J. Field" +1782 +1837
    , FischerJKF = lived "J. K. F. Fischer" +1665 +1746
    , FosterSC = lived "S. C. Foster" +1826 +1864
    , FranckC = lived "C. Franck" +1822 +1890
    , FranzR = lived "R. Franz" +1815 +1862
    , FriedrichII = lived "Friedrich II of Prussia" +1712 +1786
    , FrobergerJJ = lived "J. J. Froberger" +1616 +1667
    , FuchsR = lived "R. Fuchs" +1847 +1927
    , GabelloneG = lived "G. Gabellone" +1727 +1796
    , GalileiV = lived "V. Galilei" +1520 +1591
    , GastoldiG = lived "G. Gastoldi" +1556 +1622
    , GauntlettHJ = lived "H. J. Gauntlett" +1805 +1876
    , GershwinG = lived "G. Gershwin" +1898 +1937
    , GervasioGB = Composer::{
      , name = "G. B. Gervasio"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1725), died = Some (Year.Circa +1785) }
      }
    , GesualdoC = lived "C. Gesualdo" +1566 +1613
    , GiardiniFd = lived "Felice de Giardini" +1716 +1796
    , GibbonsO = lived "O. Gibbons" +1583 +1625
    , GigoutE = lived "E. Gigout" +1844 +1925
    , GiordanoG = lived "G. Giordano" +1748 +1798
    , GiulianiM = lived "M. Giuliani" +1781 +1829
    , GiulianoG = Composer::{
      , name = "G. Giuliano"
      , life = Life.Floruit { years = Active.Year +1750, circa = True }
      }
    , GlaserCG = lived "C. G. Glaser" +1784 +1829
    , GlazunovA = lived "A. Glazunov" +1865 +1936
    , GlinkaM = lived "Mikhail Glinka" +1804 +1857
    , GloverCW = lived "C. W. Glover" +1797 +1868
    , GobbaertsL = Composer::{
      , name = "L. Streabbog"
      , realName = Some "J. L. Gobbaerts"
      , life =
          Life.Dates
            { born = Some (Year.Exact +1835), died = Some (Year.Exact +1886) }
      }
    , GossJ = lived "J. Goss" +1800 +1880
    , GossecFJ = lived "F.-J. Gossec" +1734 +1829
    , GottschalkLM = lived "L. M. Gottschalk" +1829 +1869
    , GounodC = lived "C. Gounod" +1818 +1893
    , GranadosE = lived "Enrique Granados" +1867 +1916
    , GrandiA = lived "A. Grandi" +1577 +1630
    , GreiterM = lived "M. Greiter" +1500 +1552
    , GreatorexHW = lived "H. W. Greatorex" +1816 +1853
    , GriegE = lived "E. Grieg" +1843 +1907
    , GrignyNd = lived "N. de Grigny" +1672 +1703
    , GruberFX = lived "F. X. Gruber" +1787 +1863
    , HallRB = lived "R. B. Hall" +1858 +1907
    , HandelGF = lived "G. F. Handel" +1685 +1759
    , HanonCL = lived "C. L. Hanon" +1819 +1900
    , HasseJA = lived "J. A. Hasse" +1699 +1783
    , HastingsT = lived "T. Hastings" +1784 +1872
    , HattonJ = Composer::{
      , name = "J. Hatton"
      , life = Life.Dates { born = None Year, died = Some (Year.Exact +1793) }
      }
    , HaydnFJ = lived "F. J. Haydn" +1732 +1809
    , HaydnJM = lived "J. M. Haydn" +1737 +1806
    , HeiseP = lived "P. Heise" +1830 +1879
    , HildachE = lived "E. Hildach" +1849 +1924
    , HolstGT = lived "G. T. Holst" +1874 +1934
    , HoretzkyF = lived "F. Horetzky" +1796 +1870
    , HorsleyCE = lived "C. E. Horsley" +1822 +1876
    , HughesJ = lived "J. Hughes" +1873 +1932
    , Hulak-ArtemovskyS = lived "Semen Hulak-Artemovsky" +1813 +1873
    , HullahJ = lived "J. Hullah" +1812 +1884
    , HumperdinckE = lived "E. Humperdinck" +1873 +1916
    , HunterC = lived "C. Hunter" +1876 +1906
    , IlievGK = living "G. K. Iliev" +1977
    , InallsJ = lived "J. Inalls" +1764 +1828
    , Ippolitov-IvanovM = lived "M. Ippolitov-Ivanov" +1859 +1935
    , JamesJ = lived "J. James" +1833 +1902
    , JanequinC = Composer::{
      , name = "C. Janequin"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1485), died = Some (Year.Exact +1558) }
      }
    , JapartJ = Composer::{
      , name = "J. Japart"
      , life =
          Life.Floruit
            { years = Active.Span { first = +1474, last = +1507 }
            , circa = False
            }
      }
    , JarmanT = lived "T. Jarman" +1776 +1861
    , JeffreysJ = lived "J. Jeffreys" +1718 +1798
    , JohnsonD = Composer::{
      , name = "D. Johnson"
      , life = Life.Living { born = None Year }
      }
    , JolyD = Composer::{
      , name = "D. Joly"
      , life = Life.Dates { born = None Year, died = Some (Year.Exact +1879) }
      }
    , JoplinS = lived "S. Joplin" +1868 +1917
    , JudeWH = lived "W. H. Jude" +1851 +1922
    , KeyperFJ = lived "Franz Joseph Keyper" +1756 +1815
    , KiallmarkGF = lived "G. F. Kiallmark" +1804 +1887
    , KnappPP = lived "P. P. Knapp" +1839 +1908
    , KnjzeF = lived "F. Knjze" +1784 +1840
    , KocherC = lived "C. Kocher" +1786 +1872
    , KoenigJB = lived "J. B. Koenig" +1691 +1758
    , KoppraschG = Composer::{
      , name = "G. Kopprasch"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1800), died = Some (Year.Circa +1833) }
      }
    , KopylovA = lived "A. Kopylov" +1854 +1911
    , KosenkoV = lived "Viktor Kosenko" +1896 +1938
    , Kruetzer = Composer::{
      , name = "Kruetzer"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , KuffnerJ = lived "J. Küffner" +1776 +1856
    , KuhlauF = lived "F. Kuhlau" +1786 +1832
    , KuhnauJ = lived "J. Kuhnau" +1660 +1722
    , KuhnelA = lived "A. Kuhnel" +1645 +1700
    , KumarR = living "R. Kumar" +1988
    , LachnerF = lived "F. Lachner" +1803 +1890
    , LaloE = lived "E. Lalo" +1823 +1892
    , LassusOd = Composer::{
      , name = "O. de Lassus"
      , life =
          Life.Dates
            { born = Some (Year.Either { year = +1530, alt = +1532 })
            , died = Some (Year.Exact +1594)
            }
      }
    , LaubF = lived "F. Laub" +1832 +1875
    , LeoL = lived "L. Leo" +1694 +1744
    , LisztF = lived "F. Liszt" +1811 +1886
    , LoeilletJB = lived "J. B. Loeillet" +1680 +1730
    , LottiA = Composer::{
      , name = "A. Lotti"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1667), died = Some (Year.Exact +1740) }
      }
    , LowryR = lived "R. Lowry" +1826 +1899
    , LullyJB = lived "J. B. Lully" +1632 +1687
    , LutherM = lived "M. Luther" +1483 +1546
    , LutkinPC = lived "P. C. Lutkin" +1858 +1931
    , LysenkoM = lived "Mykola Lysenko" +1842 +1912
    , MagnenatS = living "S. Magnenat" +1980
    , MajorJ = Composer::{
      , name = "J. Major"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , ManciniF = lived "F. Mancini" +1672 +1737
    , MannAH = lived "A. H. Mann" +1850 +1929
    , MarcelloB = lived "B. Marcello" +1686 +1739
    , MarenzioL = Composer::{
      , name = "L. Marenzio"
      , life =
          Life.Dates
            { born = Some (Year.Uncertain +1553)
            , died = Some (Year.Exact +1599)
            }
      }
    , MarshSB = lived "S. B. Marsh" +1798 +1875
    , MartiniGB = lived "G. B. Martini" +1706 +1784
    , MasonL = lived "L. Mason" +1792 +1872
    , MatiegkaWT = lived "W. T. Matiegka" +1773 +1830
    , MehulEN = lived "E. N. Méhul" +1763 +1817
    , Mendelssohn-BartholdyF = lived "F. Mendelssohn-Bartholdy" +1809 +1847
    , MercadanteS = lived "S. Mercadante" +1795 +1870
    , MertzJK = lived "J. K. Mertz" +1806 +1856
    , MessiterAH = lived "A. H. Messiter" +1834 +1916
    , MethfesselA = lived "A. Methfessel" +1785 +1869
    , MilanL = lived "L. Milan" +1536 +1561
    , MinkusLA = lived "L. A. Minkus" +1826 +1917
    , MonkWH = lived "W. H. Monk" +1823 +1889
    , MontePd = lived "P. de Monte" +1521 +1603
    , MonteverdiC = lived "C. Monteverdi" +1567 +1643
    , MooreT = lived "T. Moore" +1779 +1833
    , MorelandC = Composer::{
      , name = "C. Moreland"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , MorleyT = Composer::{
      , name = "T. Morley"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1557), died = Some (Year.Exact +1602) }
      }
    , MozartWA = lived "W. A. Mozart" +1756 +1791
    , MuellerAE = lived "A. E. Müller" +1767 +1817
    , MuellerW = lived "W. Müller" +1767 +1835
    , MuffatG = lived "G. Muffat" +1653 +1704
    , MullenJW = Composer::{
      , name = "J. W. Mullen"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , MurrayJR = lived "J. R. Murray" +1841 +1905
    , MussorgskyM = lived "M. Mussorgsky" +1839 +1881
    , NaujalisJ = lived "J. Naujalis" +1869 +1934
    , NeithardtA = lived "A. Neithardt" +1793 +1861
    , NeumarkG = lived "G. Neumark" +1621 +1681
    , NicolaiP = Composer::{
      , name = "P. Nicolai"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , NielsenCA = lived "C. A. Nielsen" +1865 +1931
    , OlsonJJ = living "Jeffrey Olson" +1947
    , PachelbelJ = lived "J. Pachelbel" +1653 +1706
    , PaganiniN = lived "N. Paganini" +1782 +1840
    , PapezikR = living "R. Papezik" +1974
    , PeaceAL = lived "A. L. Peace" +1844 +1912
    , PeaseAH = lived "A. H. Pease" +1838 +1882
    , PejacsevichD = lived "D. Pejacsevich" +1885 +1923
    , PergolesiGB = lived "G. B. Pergolesi" +1710 +1736
    , PezeliusJ = lived "J. Pezelius" +1639 +1694
    , PleyelIJ = lived "I. J. Pleyel" +1757 +1831
    , PorporaN = lived "N. Porpora" +1686 +1768
    , Powlwheel = Composer::{
      , name = "Mr. Powlwheel"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , PresJd = Composer::{
      , name = "J. des Prés"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1440), died = Some (Year.Exact +1521) }
      }
    , PriuliG = Composer::{
      , name = "G. Priuli"
      , life =
          Life.Dates
            { born = Some (Year.Century +15), died = Some (Year.Century +16) }
      }
    , PurcellH = lived "H. Purcell" +1658 +1695
    , QuantzJJ = lived "J. J. Quantz" +1697 +1773
    , RachmaninoffS = lived "S. Rachmaninoff" +1873 +1943
    , RameauJP = lived "J. P. Rameau" +1683 +1764
    , Reddings = Composer::{
      , name = "Mr. Reddings"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , RednerLH = lived "L. H. Redner" +1830 +1908
    , RegerM = lived "M. Reger" +1873 +1916
    , RiedingO = lived "O. Rieding" +1840 +1918
    , RiesF = lived "F. Ries" +1784 +1838
    , Rimsky-KorsakovN = lived "N. Rimsky-Korsakov" +1844 +1908
    , RitterC = Composer::{
      , name = "C. Ritter"
      , life =
          Life.Dates
            { born = Some (Year.Uncertain +1645)
            , died = Some (Year.Uncertain +1725)
            }
      }
    , RoberdayF = lived "F. Roberday" +1624 +1680
    , RollaA = lived "A. Rolla" +1757 +1841
    , RootGF = lived "G. F. Root" +1820 +1895
    , RossiniG = lived "G. Rossini" +1792 +1868
    , RougetdeLisleCJ = lived "C. J. Rouget de Lisle" +1760 +1836
    , RoyerJNP = lived "J.-N.-P. Royer" +1705 +1755
    , RudorffE = lived "E. Rudorff" +1840 +1916
    , Saint-SaensC = lived "C. Saint-Saëns" +1835 +1921
    , SancesGF = lived "G. F. Sances" +1600 +1679
    , SantistebanGC = lived "G. C. Santisteban" +1866 +1919
    , SanzG = lived "G. Sanz" +1640 +1710
    , SardainL = living "L. Sardain" +1979
    , SatieE = lived "E. Satie" +1866 +1925
    , ScarlattiD = lived "D. Scarlatti" +1685 +1757
    , ScheidemannH = Composer::{
      , name = "H. Scheidemann"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1595), died = Some (Year.Exact +1663) }
      }
    , SchmelzerJH = Composer::{
      , name = "J. H. Schmelzer"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1623), died = Some (Year.Exact +1680) }
      }
    , SchopJ = Composer::{
      , name = "J. Schop"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1590), died = Some (Year.Circa +1665) }
      }
    , SchreckG = lived "G. Schreck" +1849 +1918
    , SchubertF = lived "F. Schubert" +1797 +1828
    , SchulzJAP = lived "J. A. P. Schulz" +1747 +1800
    , SchumannR = lived "R. Schumann" +1810 +1856
    , ScottCHF = lived "C. H. F. Scott" +1841 +1897
    , ScriabinA = lived "A. Scriabin" +1872 +1915
    , SherwinWF = lived "W. F. Sherwin" +1826 +1888
    , SidwellA = living "A. Sidwell" +1989
    , SilcherF = lived "F. Silcher" +1789 +1860
    , SittH = lived "H. Sitt" +1850 +1922
    , SmallwoodW = lived "W. Smallwood" +1831 +1897
    , SmartHT = lived "H. T. Smart" +1813 +1879
    , SorF = lived "F. Sor" +1778 +1839
    , SousaJP = lived "J. P. Sousa" +1854 +1932
    , Spagnoletti = Composer::{
      , name = "Spagnoletti"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , SpeerD = lived "D. Speer" +1636 +1707
    , SpohrL = lived "L. Spohr" +1784 +1859
    , StainerJ = lived "J. Stainer" +1840 +1901
    , StanchinskyAV = lived "A. V. Stanchinsky" +1888 +1914
    , StetsenkoK = lived "Spyrydon Cherkasenko" +1882 +1922
    , StraussF = lived "F. Strauss" +1822 +1905
    , StraussJJ = lived "J. Strauss Jr." +1825 +1899
    , SullivanA = lived "A. Sullivan" +1842 +1900
    , SuterH = lived "H. Suter" +1870 +1926
    , SzervacA = living "A. Szervác" +1973
    , TallisT = lived "T. Tallis" +1510 +1585
    , TarregaF = lived "F. Tarrega" +1852 +1909
    , TchaikovskyPI = lived "P. I. Tchaikovsky" +1840 +1893
    , TelemannGP = lived "G. P. Telemann" +1681 +1767
    , TeschnerM = lived "M. Teschner" +1584 +1635
    , TiddemanM = lived "M. Tiddeman" +1837 +1909
    , TitelouzeJ = lived "J. Titelouze" +1563 +1633
    , TourjeeLE = lived "L. E. Tourjee" +1858 +1913
    , TownerDB = lived "D. B. Towner" +1833 +1896
    , TurpinT = lived "T. Turpin" +1873 +1922
    , UgolinoV = Composer::{
      , name = "V. Ugolino"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , VaccaiN = lived "Nicola Vaccai" +1790 +1848
    , ValentiniG = Composer::{
      , name = "G. Valentini"
      , life =
          Life.Dates
            { born = Some (Year.Either { year = +1582, alt = +1583 })
            , died = Some (Year.Exact +1649)
            }
      }
    , ValvasensiLG = lived "L. G. Valvasensi" +1585 +1661
    , VeliumovA = Composer::{
      , name = "A. Veliumov"
      , life = Life.Dates { born = None Year, died = None Year }
      }
    , VerdiG = lived "G. Verdi" +1813 +1901
    , VictoriaTLd = lived "T. L. de Victoria" +1549 +1611
    , VidalPA = lived "P. A. Vidal" +1863 +1931
    , VinciL = lived "L. Vinci" +1690 +1730
    , VitaliF = Composer::{
      , name = "F. Vitali"
      , life =
          Life.Dates
            { born = Some (Year.Circa +1599), died = Some (Year.Exact +1653) }
      }
    , VivaldiA = lived "A. Vivaldi" +1678 +1741
    , VolkmannR = lived "R. Volkmann" +1815 +1883
    , WadeJF = lived "J. F. Wade" +1711 +1786
    , WanhalJ = lived "J. Wanhal" +1739 +1813
    , WeckmannM = lived "M. Weckmann" +1621 +1674
    , WeelkesT = lived "T. Weelkes" +1576 +1623
    , WernerH = lived "H. Werner" +1800 +1833
    , WidorC = lived "C. Widor" +1845 +1937
    , WilliamsR = lived "R. Williams" +1782 +1818
    , WilliamsRH = lived "R. H. Williams" +1805 +1876
    , WillisRS = lived "R. S. Willis" +1819 +1900
    , WittCF = lived "C. F. Witt" +1660 +1716
    , WorrallH = lived "H. Worrall" +1825 +1902
    , WyethJ = lived "J. Wyeth" +1770 +1858
    , Yaniewicz = lived "Yaniewicz" +1762 +1848
    , ZanoniM = living "M. Zanoni" +1964
    , Anonymous = Composer::{ name = "Anonymous", life = Life.Undated }
    , Traditional = Composer::{ name = "Traditional", life = Life.Undated }
    }
