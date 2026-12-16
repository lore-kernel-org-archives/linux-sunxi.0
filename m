Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391749;
	b=w6/EWkZg6caD9+kwqEliby9HUwa+H2VWp9FTsnkrdUjShw7v5pKp9ZTo+lwMrac6sH8v
	 i5adZCjmspYcLC3TylIkkcmgF5f0I8uIqKdmVcuwMQ/6ppPgjziMyBimlpBckp3Wls8j4
	 d5E8KwRUbziMnHJelORjD4I5nKi3PtdnLW0YH7aUaehM97SmIpSG/kCQuH9feesZ/f+/Y
	 j/PjQUVffaGSLLnabFpAD/zx8IVdFmCh/vBbu3D8iQvSOmZkQqNwxVHdMdmBj+rWJmy/+
	 u3KvrPOYir8SbfDrw6ldBi+D7jXL6T9AHCDal/p+JuBwC+vtladXrR2zlMA29Qk2UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZXGeW2h5+3BGHHffQRy4ijjOY7Xym/D+IPmr+eCfRjk=;
	b=DHGWiOnQUsCa2CX8JRn06hSgPzrT8BAQ8VRe+MHCwUzrTRxNOErAJGQ8DSg+pRWzVXYK
	 eqdPBXY+V/DCoF/e+73Cl05eEX269cvzKp8XKjUaUz7shOyUweaEcPC6ri/+NEUAOLN7S
	 9V+ts8egrPOeV6nHyXe8bx8Scvvpgwtf0SyQHTjjN4RgiWuLp0PjUtrUgbeeAZq7Mx+lZ
	 ANZe6PT8MteS1BcVFUQ/FfLxd7m+wN5TON/CffClgWYOtRozhnbl0ONGS8CeGiyhGTsMO
	 2TgvTG4it5ysxeuhTvZHv8A19Q6KzGdfmzSVsZZWpeANIq2BljFjvkW+8wizXY1HA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC2iNbU6;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E32D606A322
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E32D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jC2iNbU6
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1050471a34.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391747; x=1797996547; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZXGeW2h5+3BGHHffQRy4ijjOY7Xym/D+IPmr+eCfRjk=;
        b=jC2iNbU6p25MSJeTtPZP+WW9t4OvyXMZajQThaorlt2XKRcCeHpiAaUJf5GaL1XTY4
         nzWYy/10M3JH1H30G4wOl0jN1xJ1CIQpNY5IU8yu1Hg9v/R2AvJbIHtYFCuzO8J/JDPn
         gNKqflOFWpEEDgM8bZIpba14Ghlb5hzwbWGRWVqwNv6YWOhn6IE6nosn6A5yVItJpDd6
         uIxyC9y1uleFtWzDTVrIcsaV0YbdAgOdfj3PpzwIPk828tuJnMUTg8AlURQoZEjay/Q+
         /Nlj0gKGdTdHnmp195MjWxIx78E/8ZTg30y9e1zG5AGqgdo2zb7Sj+GRzG5nprkQZU08
         hrWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391747; x=1797996547;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZXGeW2h5+3BGHHffQRy4ijjOY7Xym/D+IPmr+eCfRjk=;
        b=E+8vXYBN2JSx2SG9WvOShZDdF1fOroIBsfoOnz4u38VTT6XSsO0r0r+QZX64rpFxzY
         02HC73RaROc52PQoOnQqfRzihZ5dZAoSxA9YeWsb10gWT4ytTuM6E+ffvxJaD3tsax9r
         dh8b2btGVVjVUeNfuiFqQFxydCoR/by3uYAvOPadPZ5V+Y4f4cCJAdrVlzPtc+T0KDjg
         OFspb0U0LQ359DrECfmXj8OWgIWTeh5niQRBLjtfLwQvh80mIt7g0lhuZbXQirgx1ylh
         eZImXkfddp4bh41vVypWvqE+2DgsFSNryqJLkjkP6jZbuEGyPMVTxfBH7GWd8p83ej3Z
         0tSQ==
X-Forwarded-Encrypted: i=1; AL+hErGeFLnDCgWMAzwGJEVnawlfAm3sAmDbIjUjaUbuMAlFAp/g1gFUcN0gBdA0EjkasNcrIEVhiHX7FG1kFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG9R/vaESv+W13nhh5nV8cXATPqjIzobrGe+mW4p8Vz1xzXK9tm
	9zO6gtB09Zo27A58s2onSNSJ9GunG4R9NOnzsK8gmilBACbTcgEMlGgu
X-Gm-Gg: AZFdTZdCUOZ96FF0VADi4zjIzhR9PFHn2zJ1oqzMYvS+VRgeU2WGus/s+OeIoZIsA5+
	9Db6Ve8YG6MLzuFDM/kUoB4CF7wWKSMIBw4TM91jpBKEHF6M5LiGh6iaOqwJQPNB3BHZ4C1gDJT
	wDPBR8lNvIeDWNRooARu5NyNjUIhQKuYl+szIVpZNSDmnGiwXTdtobtOw/EPrBKdzHwOhsiCS9l
	A8DB3+CdbJuC1swFICyeEOlOQlEP0BwP8OdGppnkiGaGDq+BoTV16rd3fOY1jaM6z7ePRUef9uM
	UeFnMBKE0lrp2V7BQ975/9nr6mOsAAgstBbyuoL98SPKG07NjVeElPI8B8CKx6gSEPaT2E+rzaP
	P0I7u/Ihun56ZzONBNPVS3m4VSKXzwCA7veYHwnyLFi4AlEzWNyGB0pdgenXIl5adxavBJSD20B
	PAb0gfusflMSuV+WwXsR65Vy1YKkSkRUfvOaV/RT+26MALdZI4L4SpyV2ahI4v1gw059UBdN/Pz
	qCidm5Zkgn4ArTlmWn4qJ2XTsLM49Pyp1KDpKgjrCwYNVg6GWenddDUwdStyKAKRJzn1V5+Q+g2
	lKhgX/RpLinGeljLy/JyL6D0bXrXo3FAMX5GfQRiUf+cvg7vNJfWrCI9M+UNrOHjITG3M4bHMKt
	aS7fQ/eKoipG7TaHnNCcSHT9vpbksZwQAC1ftxFoVO+GGf3QHMjz+jBy9L7Xue4c0PQ8YsYRhDI
	M14jQtxcK5ZKkyJOZo/+VhcWQOjKIA1EeHwp0ujAp5Yw3/BUOino475BwKvvrYakkNtqNkXVc2O
	4s=
X-Received: by 2002:a05:6830:680b:b0:862:a48e:24e1 with SMTP id 46e09a7af769-8661cf5d275mr639371a34.17.1797391746749;
        Tue, 15 Dec 2026 19:29:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v14 00/13] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Date: Tue, 15 Dec 2026 20:28:57 -0700
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42U227bMAxAfyXw8xyLoqhLnvYfwx50oRJvTdI5T
 tCi6L+PTjDUTTZjtgFDNnl451tz4qHnU7NZvTUDX/pTfzzIAcyXVZN38bDlti/yodFKW1Bat6d
 z2vdju7Ng23Mcxrb29dheoM0Uay6VKSfViPrzwLV/ubK/fb+dRfcH53HiTRK7/jQeh9er8QtMc
 n/M4L/NyKNaNhFTZM0p+q/bfeyf1vm4byYzF/2/IC2gWBUFJGUs0j0I5yCzAEIBaW9rhuQzZrg
 HmTnILYCMgAo6VuBrUdHeg2gOCgsgEhBhMoiRU6oPObIfICEtgOwU2lTYhMYmle9Bbg5aSrYTU
 A6sjS/W02OO/BxECyAvIDBSkKITeJPuQWEOWspREBBWhcFCiezjPQjUB0mrpfqDmnyKoSZTXfh
 LJ8GsubVIL6Cm7q6MJWNCco8JBz1HwRJq6u8UK5VIGZWqDyicoxYDnDqcqU7zXdGUT/30fpvtg
 X+dZX2Mt4FvUjxxK/+FuFlZEzUhFu0sowtyYSYKkIAtuZpsMj5D1dNSuCqOA/NmtRvH59Om67b
 9uP7Jw4Gf1sdh2z2fU3fK++6pP5xfutuPSabbDrz9uevG8XUtx5W82wO/jNdlFMe8k1W2WWWIk
 ZgDICpgZ2ysnJOVuIrymIvV1Tok+KwVglEQASvlABEZovPEhQsYL64X5abOxvRZy6VQZZoJJfp
 YbfCiQJUikUGSu5RpsKjcaSmO2hBLKylXIhBJgmxy0UIkKwsGa8qZ+bOWRVsp5KJI3C/MyoMqM
 YB24Bwql8T5Yny61v6a5DTEQ95Ny/hWvu6h8qZ5f/8NTd8CryMGAAA=
X-Change-ID: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

DesignWare UART receive thresholds are one byte, one quarter full, one
half full and two bytes below full. Describe this mapping in dwlib so
CPR-described DW and LPSS ports use their actual FIFO depth when reporting
or setting rx_trig_bytes. Widen the 8250 threshold tables, setter byte
counts and sysfs parser to 16 bits to support larger DW FIFOs, including
the 2 KiB configuration.

Enable the same interface for Octeon, defaulting to its 64-byte FIFO
when firmware omits the depth. If the supplied depth cannot be used
for the trigger table, register the UART without the optional controls.
Expose rx_trig_bytes for ports supplying both trigger callbacks, including
port types without a static trigger table. Retain Octeon's special register
accessors, optional-register probe bypass and existing DMA selection.

Reuse the same trigger setup for the Allwinner integrations. H616 has
fixed 256-byte FIFOs without a readable FIFO-depth register. A523, A527
and T527 have different depths across their UARTs and report each port's
depth in the FIFO Clock Control register. Select the fixed platform-data
depth when provided, otherwise read FCC, and validate the depth before
building the threshold table.

Dedicated compatibles select the Allwinner configuration without probing
overlapping optional DesignWare registers. Keep PORT_16550A, configure
automatic flow control, preserve BUSY-safe integer divisor programming
and keep the UART clock gate enabled during termios changes. The sunxi
setup uses PIO. Where the driver has to drain TX with interrupts
disabled to clear BUSY, retain the 16-byte transmit batch while using
the full FIFO depth for receive triggers.

The first two patches fix Airoha HSUART trigger selection and limit
Moxa MUEx50 thresholds to the physical FIFO size. The next six prepare
the DesignWare setup callbacks, widen the byte counts and share the
trigger conversion and sysfs support. Patches 9-12 add the Allwinner
bindings and driver support. Patch 13 enables the Octeon thresholds.
The SoC DTS changes will go separately through the platform tree.

This series applies to tty-next at 64a2533d276e with patches 1-5 of
the combined 8250 fixes v2 [2]. These cover divisor and RX trigger
callback lifetime and BUSY-safe fractional divisor programming.

[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v14:
- Split the Moxa hardware FIFO limit from the u16 conversion (Crescent).
- Expose rx_trig_bytes only for identified ports and clear the attribute
  group when reusing a slot or restoring an ISA port.
- Preserve the MStar MSC313 optional-register probe bypass.
- Rebase on tty-next with patches 1-5 of the combined 8250 fixes v2.
- Link to v13: https://patch.msgid.link/20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com

Changes in v13:
- Stop at the first unused RX trigger entry so requests for 4 bytes
  or more on Airoha HSUART select the 4-byte trigger.
- Serialize DW RX trigger reads with port reconfiguration. Reject reads
  and writes if the port type is unknown or the FIFO is unavailable.
- Keep the 16550A transmit batch and drain budget on Allwinner UARTs
  that require the BUSY workaround.
- Keep registering Octeon ports if the firmware FIFO size cannot be
  represented in the RX trigger table.
- Rebase on tty-next at c1bfad76b83c.
- Link to v12: https://patch.msgid.link/20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com

Changes in v12:
- Reject DW RX trigger writes after the serial core has released the port,
  before taking a runtime PM reference or touching the FIFO control register.
- Link to v11: https://patch.msgid.link/20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com

Changes in v11:
- Rebase on tty-next with v3 of the RX trigger callback-lifetime fix.
- Bound Moxa RX trigger writes by the physical 128-byte FIFO as well as
  the configured FIFO size.
- Enable runtime PM before publishing the DW port and hold it active
  through registration so the first sysfs write can program the trigger.
- Explain why the Allwinner UART setup keeps using PIO.
- Link to v10: https://patch.msgid.link/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com

Changes in v10:
- Rebase on current tty-next and the rebased BUSY-safe divisor fix.
- Kryštof Černý tested the CPR-derived thresholds on RK3328 with v8 [0].
  Arun Iyengar tested v6 patches 1–7 on H616 [1].
- Link to v9: https://patch.msgid.link/20261109-submit-h616-uart-fifo-v1-v9-0-3f03961dae8a@gmail.com

[0] https://lore.kernel.org/r/873c22a2-fd3f-4927-a06f-16a73c30de86@gmail.com/
[1] https://lore.kernel.org/r/179534023971.231108.3039673113639895699@gmail.com/

Changes in v9:
- Keep the conditional setup call and place its error check outside the
  conditional in the preparatory patch, following Andy's review.
- Use FIELD_MODIFY() to update the RX trigger field, converting the FCR
  encoding back to its field value first.
- Collect Andy's Reviewed-by for setup error propagation.
- Link to v8: https://patch.msgid.link/20261105-submit-h616-uart-fifo-v1-v8-0-14024d2b184b@gmail.com

Changes in v8:
- Defer the H616 and A523 DTS changes for separate submission through the
  platform tree, following Krzysztof's review.
- Separate the dw8250_setup_port() return-type conversion and caller error
  handling into a preparatory patch before the platform setup refactor,
  following Andy's review.
- Place the RX trigger table first in the hardware-configuration members
  of dw8250_port_data, following Andy's review.
- Group and comment the fixed-depth/FCC selection, and use the conditional
  operator for Octeon's default FIFO depth, following Andy's review.
- Carry Andy's Reviewed-by for the H616 driver configuration.
- Link to v7: https://patch.msgid.link/20261103-submit-h616-uart-fifo-v1-v7-0-c9e248d685c1@gmail.com

Changes in v7:
- Rebase onto tty-next at 6628e7d4c6b2 (7.4-rc1), keeping the latest
  posted DW divisor v4 and RX trigger lifetime prerequisites.
- Keep the shared conversion internal to 8250_base now that both callers
  are linked there.
- Move callback-based sysfs exposure ahead of the common DW trigger setup.
- Expose rx_trig_bytes when a port supplies both trigger callbacks, even
  when its port type has no static threshold table.
- Initialize Octeon's FIFO-relative thresholds from its fixed depth while
  preserving register access and DMA selection.
- Widen the 8250 RX trigger tables, setter callback and sysfs parser to
  16-bit byte counts for the larger FIFO depths supported by DesignWare.
- Move FIFO-relative threshold construction and the trigger callbacks
  into dwlib, and use them for CPR-described DW and LPSS ports as well
  as the Allwinner integrations, following Andy's review.
- Share FIFO-depth validation and propagate setup failures through the
  DW and LPSS probe paths before registering a port.
- Keep the existing integer loop in the extracted conversion helper,
  following Andy's review.
- Use explicit fixed-depth and FCC-discovery branches in sunxi setup,
  following Andy's review.
- Clarify that FIFO-relative RX triggers are shared DesignWare behavior;
  describe Allwinner FIFO discovery and register-layout details separately.
- Link to v6: https://patch.msgid.link/20261102-submit-h616-uart-fifo-v1-v6-0-25afcb346b0c@gmail.com

Changes in v6:
- Export the shared RX trigger conversion in the SERIAL_8250 namespace
  and explain how driver callbacks avoid new legacy port types.
- Lead the H616 trigger description with the FIFO-relative mapping
  and include array_size.h explicitly.
- Name the trigger divisors and full-FIFO margin, reusing them for
  FCC depth validation. Explain that the upper bound follows the
  current byte-sized 8250 interface and can be widened with it.
- Describe the fixed-depth platform-data field independently of sunxi.
- Carry Ilpo's setup/helper review tags and Krzysztof's A523 binding ack.
- Link to v5: https://patch.msgid.link/20261029-submit-h616-uart-fifo-v1-v5-0-53b433aebbf8@gmail.com

Changes in v5:
- Reject FIFO depths that cannot produce positive, byte-sized RX trigger
  thresholds, report the invalid size and propagate setup errors to probe.
- Add the A523 UART compatible and use it for the shared CPUX UART nodes,
  including those inherited by the A527 and T527 boards.
- Read the FIFO depth from FCC when sunxi platform data has no fixed
  depth, preserving the fixed H616 configuration and FCC clock controls.
- Explain why the per-port trigger table is derived from the FIFO depth;
  use the same sunxi helper for the FCC-discovered A523-family ports.
- Move the shared RX trigger conversion helper into 8250_port.c and
  export it, following Ilpo's review; retain Andy's review tags.
- Use FIELD_PREP() and an intermediate trigger value when building the
  sunxi table, following Ilpo's review.
- Select the DMA setup helper directly for the 64-bit-only Octeon
  platform and match the single-line comment style, following Andy's review.
- Carry Krzysztof's Acked-by for the unchanged H616 binding addition.
- Link to v4: https://patch.msgid.link/20261027-submit-h616-uart-fifo-v1-v4-0-d37e018fd0a6@gmail.com

Changes in v4:
- Introduce common Allwinner setup helpers with the fixed FIFO depth
  supplied by compatible-specific platform data.
- Rebase onto tty-next at 6b4b543fa187 and the posted DW divisor v4 fix,
  installing the BUSY-safe setter after platform setup.
- Use an early return for FIFO-less DMA setup, following Andy's review.
- Default to generic setup when platform data has no setup callback.
- Select Octeon's optional-register discovery with IS_ENABLED() in its
  setup helper, preserving the existing 32-bit and 64-bit behavior.
- Extract the shared 8250 bytes-to-FCR conversion, including the
  unsupported-table check, into a preparatory patch and use it for
  H616, following Andy's review.
- Set the fixed 256-byte FIFO depth in H616 platform data and omit
  fifo-size from its binding and DTS, following Krzysztof's review.
- Precompute the Allwinner RX thresholds during setup and retain the
  sunxi FIFO-depth helper for filling the table. Use named FCR encodings
  in the helper, following Jiri's review.
- Share threshold-table initialization and callback assignment through
  a sunxi RX trigger setup helper.
- Group and comment the H616 trigger and RS485 setup.
- Link to v3: https://patch.msgid.link/20261024-submit-h616-uart-fifo-v1-v3-0-286fc1b8c3c1@gmail.com

Changes in v3:
- Introduce a platform-data setup callback in a preparatory patch,
  replacing skip_autocfg and preserving the existing Octeon setup.
- Describe each H616 UART's FIFO capacity with the standard fifo-size DT
  property and use the value already read by uart_read_port_properties().
- Derive the Allwinner RX trigger thresholds from the FIFO depth.
- Use an unsigned trigger index and conditional runtime PM guard,
  preserving error propagation when the device cannot resume.
- Rebase onto tty-next, replacing the earlier DMA prerequisites with the
  posted RX trigger callback-lifetime fix.
- Separate DMA enablement into follow-up work, retaining PIO operation
  for the H616 FIFO configuration.
- Link to v2: https://lore.kernel.org/r/20261023-submit-h616-uart-fifo-v1-v2-0-af0593504635@gmail.com

Changes in v2:
- Keep PORT_16550A and set the FIFO size, transmit load and capabilities
  during setup, following Andy's review.
- Select H616 setup through the matched platform-data pointer and remove
  the type and DMA burst-size platform-data members.
- Use get_rxtrig/set_rxtrig for the 1/64/128/254-byte receive thresholds,
  with port locking and runtime PM around register updates. Keep the
  standard half-full FCR default, selecting 128 bytes on H616.
- Advertise UART_CAP_AFE so CRTSCTS enables hardware automatic flow control.
- Rebase onto next-20261023 and declare the posted sun6i pause/lifetime
  fixes and their prerequisites for DMA enablement.
- Link to v1: https://lore.kernel.org/r/20261023-submit-h616-uart-fifo-v1-v1-0-e4a3bae2eba8@gmail.com

To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
James Hilliard (13):
      serial: 8250: stop at the first unused RX trigger entry
      serial: 8250_mxpcie: bound the RX trigger by the hardware FIFO size
      serial: 8250_dw: allow port setup to report errors
      serial: 8250_dw: select port setup through platform data
      serial: 8250: widen RX trigger byte counts to 16 bits
      serial: 8250: share the RX trigger conversion helper
      serial: 8250: expose RX trigger controls for custom callbacks
      serial: 8250_dw: derive RX trigger thresholds from the FIFO depth
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner H616
      serial: 8250_dw: configure the Allwinner H616 UART
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner A523
      serial: 8250_dw: discover Allwinner A523 FIFO depths through FCC
      serial: 8250_dw: configure RX trigger thresholds for Octeon

 .../bindings/serial/snps-dw-apb-uart.yaml          |   2 +
 drivers/tty/serial/8250/8250.h                     |   4 +-
 drivers/tty/serial/8250/8250_core.c                |   2 +
 drivers/tty/serial/8250/8250_dw.c                  | 154 ++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.c               | 115 ++++++++++++++-
 drivers/tty/serial/8250/8250_dwlib.h               |   4 +-
 drivers/tty/serial/8250/8250_lpss.c                |   4 +-
 drivers/tty/serial/8250/8250_mxpcie.c              |   5 +-
 drivers/tty/serial/8250/8250_port.c                |  30 ++--
 include/linux/serial_core.h                        |   2 +-
 10 files changed, 284 insertions(+), 38 deletions(-)
---
base-commit: 64a2533d276e3799993c5591b1e657fb6b48c1f2
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
prerequisite-patch-id: c1aa5ee913301e746afecb6ff3d083cd62f67351
prerequisite-patch-id: 99401a13f5c91a3e1a785eded1488c1d07248d3b
prerequisite-patch-id: 7b9f7e053253af698ded5f5a55435353ddfcb35d
prerequisite-patch-id: 70ea245e79607da155b6b6b7a61a56c3c3fbccee
prerequisite-patch-id: 636f59cd05673dee0810da9127177307b13fd48b

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

