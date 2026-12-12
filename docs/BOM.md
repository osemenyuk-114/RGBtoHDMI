# Detailed Bills of Materials

The tables below list the components for the supported board revisions. Refer to each board's interactive BOM for component placement and additional sourcing details.

## CPLD Hat [V6a](../Kicad_6Bit/v6a) / [V7a](../Kicad_6Bit/v7a)

<table width="100%">
  <thead>
    <tr>
      <th width="20%" align="left">Ref Des</th>
      <th width="35%" align="left">Value</th>
      <th width="10%" align="center">Quantity</th>
      <th width="35%" align="left">Package</th>
    </tr>
  </thead>
  <tbody>
    <tr><th colspan="4" align="left">Semiconductors</th></tr>
    <tr><td>U1</td><td>XC9572XL-VQFP44</td><td align="center">1</td><td>LQFP-44, 10 x 10 mm, 0.8 mm pitch</td></tr>
    <tr><td>D1, D2</td><td>LED 3mm</td><td align="center">2</td><td>3 mm through-hole LED</td></tr>
    <tr><td>D3 <sup>(V7a only)</sup></td><td>BAV70</td><td align="center">1</td><td>SOT-23 (see note below)</td></tr>
    <tr><th colspan="4" align="left">Resistors</th></tr>
    <tr><td>R1, R2, R3, R4, R5, R6</td><td>1K</td><td align="center">6</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>RN1, RN2, RN3, RN4</td><td>4K7</td><td align="center">4</td><td>4 x 0603 resistor array (Convex)</td></tr>
    <tr><td>RN5, RN6, RN7, RN8</td><td>22R</td><td align="center">4</td><td>4 x 0603 resistor array (Convex)</td></tr>
    <tr><th colspan="4" align="left">Capacitors</th></tr>
    <tr><td>C1</td><td>10uF</td><td align="center">1</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>C2, C3, C4</td><td>100nF</td><td align="center">3</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Switches</th></tr>
    <tr><td>SW1, SW2, SW3, SW4</td><td>Alps Alpine<br>SKHHBVA010</td><td align="center">4</td><td>6 mm tactile pushbutton, THT</td></tr>
    <tr><th colspan="4" align="left">Sockets / Connectors</th></tr>
    <tr><td>P1</td><td>Wurth Elektronik<br>61304021821</td><td align="center">1</td><td>2 x 20, 2.54 mm socket, vertical</td></tr>
    <tr><td>P2</td><td>Samtec<br>TSW-106-08-L-D-RA</td><td align="center">1</td><td>2 x 6, 2.54 mm pin header, right-angle</td></tr>
    <tr><td>P4 <sup>(V7a: variant A only)</sup></td><td>Wurth Elektronik<br>61300211821</td><td align="center">1</td><td>1 x 2, 2.54 mm socket, vertical</td></tr>
    <tr><td>P5</td><td>Samtec<br>SLW-105-01-T-D</td><td align="center">1</td><td>2 x 5, 2.54 mm socket, vertical</td></tr>
  </tbody>
</table>

> **Note (D3, V7a only):** Fit D3 (BAV70, SOT-23) only for the soft-reset variant B, and then leave P4 unpopulated. For variant A (V7 replica) fit P4 and omit D3. V6a has neither D3 nor the variant choice (P4 is always fitted).

## [HDMI Audio Adapter V2a](../Kicad_Audio_Adapter/v2a)

<table width="100%">
  <thead>
    <tr>
      <th width="20%" align="left">Ref Des</th>
      <th width="35%" align="left">Value</th>
      <th width="10%" align="center">Quantity</th>
      <th width="35%" align="left">Package</th>
    </tr>
  </thead>
  <tbody>
    <tr><th colspan="4" align="left">Semiconductors</th></tr>
    <tr><td>U1</td><td>PCM1808PWR</td><td align="center">1</td><td>TSSOP-14, 4.4 x 5 mm, 0.65 mm pitch</td></tr>
    <tr><td>U2</td><td>74LVC1G157</td><td align="center">1</td><td>SOT-363 (SC-70-6)</td></tr>
    <tr><td>U3, U4, U5</td><td>74LVC1G80</td><td align="center">3</td><td>SOT-353 (SC-70-5)</td></tr>
    <tr><th colspan="4" align="left">Resistors</th></tr>
    <tr><td>R1, R2</td><td>470R</td><td align="center">2</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R3, R5, R6</td><td>560R</td><td align="center">3</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R4, R7</td><td>4K7</td><td align="center">2</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Capacitors</th></tr>
    <tr><td>C1, C2</td><td>1uF</td><td align="center">2</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>C3, C4, C12</td><td>10uF</td><td align="center">3</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>C6, C7</td><td>10nF</td><td align="center">2</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>C5, C8, C9, C10, C11</td><td>0.1uF</td><td align="center">5</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Oscillator</th></tr>
    <tr><td>Y1</td><td>12.288 MHz</td><td align="center">1</td><td>SMD oscillator, 4-pad, 3.2 x 2.5 mm</td></tr>
  </tbody>
</table>

## [Analog Board V3a](../Kicad_Analog_6bit/V3a)

<table width="100%">
  <thead>
    <tr>
      <th width="20%" align="left">Ref Des</th>
      <th width="35%" align="left">Value</th>
      <th width="10%" align="center">Quantity</th>
      <th width="35%" align="left">Package</th>
    </tr>
  </thead>
  <tbody>
    <tr><th colspan="4" align="left">Semiconductors</th></tr>
    <tr><td>D1</td><td>MBR130LSFT1G</td><td align="center">1</td><td>SOD-123</td></tr>
    <tr><td>U1, U2, U3, U4, U5</td><td>TLV3512DGKR</td><td align="center">5</td><td>VSSOP-8 (DGK), 0.65 mm pitch</td></tr>
    <tr><td>U6</td><td>TS5A3159ADBVR</td><td align="center">1</td><td>SOT-23-6</td></tr>
    <tr><td>U7</td><td>74LVC4066D</td><td align="center">1</td><td>SOIC-14, 3.9 x 8.7 mm, 1.27 mm pitch</td></tr>
    <tr><td>U8</td><td>MAX5259EEE+</td><td align="center">1</td><td>QSOP-16, 3.9 x 4.9 mm, 0.635 mm pitch</td></tr>
    <tr><td>U9</td><td>MCP1754S-3302xCB</td><td align="center">1</td><td>SOT-23</td></tr>
    <tr><th colspan="4" align="left">Resistors</th></tr>
    <tr><td>R1</td><td>470R</td><td align="center">1</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>R2, R3, R4</td><td>1K</td><td align="center">3</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>R5</td><td>10K</td><td align="center">1</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>R6, R7, R8</td><td>47K</td><td align="center">3</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>R9, R10, R11</td><td>75R</td><td align="center">3</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Capacitors</th></tr>
    <tr><td>C1, C2, C3, C4, C5</td><td>100nF</td><td align="center">5</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><td>C6, C7, C8, C9</td><td>10uF</td><td align="center">4</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Sockets / Connectors</th></tr>
    <tr><td>P1</td><td>Samtec<br>SSW-106-02-T-D-RA</td><td align="center">1</td><td>2 x 6, 2.54 mm socket, right-angle</td></tr>
    <tr><td>P2</td><td>Samtec<br>TLW-104-06-T-S</td><td align="center">1</td><td>1 x 4, 2.54 mm pin header, vertical</td></tr>
    <tr><td>P4</td><td>IDC 6 pin</td><td align="center">1</td><td>2 x 3, 2.54 mm pin header, vertical</td></tr>
    <tr><td>P6, P7</td><td>Samtec<br>TLW-101-06-T-S</td><td align="center">2</td><td>1 x 1, 2.54 mm pin header, vertical</td></tr>
  </tbody>
</table>

## [Analog Board V4a](../Kicad_Analog_6bit/V4a)

The V4a board's [interactive BOM](../Kicad_Analog_6bit/V4a/bom/ibom.html) and [fabrication files](../Kicad_Analog_6bit/V4a/manufacturing/) are also available.

<table width="100%">
  <thead>
    <tr>
      <th width="20%" align="left">Ref Des</th>
      <th width="35%" align="left">Value</th>
      <th width="10%" align="center">Quantity</th>
      <th width="35%" align="left">Package</th>
    </tr>
  </thead>
  <tbody>
    <tr><th colspan="4" align="left">Semiconductors</th></tr>
    <tr><td>D1</td><td>MBR130LSFT1G</td><td align="center">1</td><td>SOD-123</td></tr>
    <tr><td>U1, U2, U3, U4, U5</td><td>TLV3512DGKR</td><td align="center">5</td><td>VSSOP-8 (DGK), 3 x 3 mm, 0.65 mm pitch</td></tr>
    <tr><td>U6</td><td>TS5A3159ADCKR</td><td align="center">1</td><td>SOT-363 (SC-70-6)</td></tr>
    <tr><td>U7</td><td>74LVC4066PW</td><td align="center">1</td><td>TSSOP-14, 4.4 x 5 mm, 0.65 mm pitch</td></tr>
    <tr><td>U8</td><td>BH2226FV-E2</td><td align="center">1</td><td>SSOP-16, 4.4 x 5.2 mm, 0.65 mm pitch</td></tr>
    <tr><td>U9</td><td>MCP1754S-3302xCB</td><td align="center">1</td><td>SOT-23</td></tr>
    <tr><th colspan="4" align="left">Resistors</th></tr>
    <tr><td>R1</td><td>470R</td><td align="center">1</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R2, R3, R4, R12</td><td>1K</td><td align="center">4</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R5</td><td>10K</td><td align="center">1</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R6, R7, R8</td><td>47K</td><td align="center">3</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>R9, R10, R11</td><td>75R</td><td align="center">3</td><td>0805 (2012 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Capacitors</th></tr>
    <tr><td>C1, C2, C3, C4, C5</td><td>100n</td><td align="center">5</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><td>C6, C7, C8, C9</td><td>10uF</td><td align="center">4</td><td>0603 (1608 metric), SMD</td></tr>
    <tr><th colspan="4" align="left">Sockets / Connectors</th></tr>
    <tr><td>P1</td><td>Samtec<br>SSW-106-02-T-D-RA</td><td align="center">1</td><td>2 x 6, 2.54 mm socket, right-angle</td></tr>
    <tr><td>P2</td><td>Samtec<br>TLW-104-06-T-S</td><td align="center">1</td><td>1 x 4, 2.54 mm pin header, vertical</td></tr>
    <tr><td>P4</td><td>IDC 6pin</td><td align="center">1</td><td>>2 x 3, 2.54 mm pin header, vertical</td></tr>
    <tr><td>P6, P7</td><td>Samtec<br>TLW-101-06-T-S</td><td align="center">2</td><td>1 x 1, 2.54 mm pin header, vertical</td></tr>
  </tbody>
</table>

> **Note:** P5 is marked as excluded from the generated BOM in the KiCad board file and is therefore not included in the component counts above.
