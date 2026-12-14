Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237745;
	b=SXD/MEj0Fo9HFNRbc0TXOAiTr7R12OmxsN0FpyB0Y5b/1OJT8n4FM1XMhDB15fbyZlk6
	 TxoLqAsjM5fGJbhvXolvwl52uoxOv4wq3ra+Siq8xoyT8ZInnS7cIGMtiOyES/+e1sZQs
	 6lxxEVhO6CxfzhPRZh/OBMgMYFXyAAGOcS3tmq5El7/8crg8wZlTBuTvQ8/0Su6Ca6qLA
	 py2g6LoMdySIPnnCvuC71qwD6I7igGsMOxdFAwcqgrwmzVjLKXC1jRvEuoQl6vS3xrYML
	 ywptIVwNVed9eqIhAlQ65PYMSBABAew7niewa7OpDJQl1BgMl9HH6Kc26rAbtUNwRzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
	b=P5KE4b3lfm9C+UhWRZhlQ24oxkTScIr+QIt6CxZGvd8TNGmVUgM1bBvyRlRqiUqnac/t
	 VUKRQ1Q776jXA5H6Mz/agGps6S+g6uxfk5vVLPygKQcfukqldNpSidl/sk9Wg8lZykTVY
	 AHZ6BQbC8OZq8bGeGQFLWeddjszekVO8pCB76QAwq1V0tAJeSldZdIzZUIZF71JjvgLD9
	 gESVpkJlrNqhy8FeRGlsnnVo540+LR0sWKHhHs1r4hJt7tG+6xf2aLs2FZT46CyR7RJha
	 UgUJBiSocnfVAENKzhZQ3WfiOz3RdF/Cwi4LkKG9wC36iKMaSLg3SYPoy5K6TSSnLQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VTaT4C/j";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD5F606A31D
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AD5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTaT4C/j
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ac798b8bbso1922798eaf.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237744; x=1797842544; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
        b=VTaT4C/jkA/tHnNsIbqMytYhb52FRj5d+kRA477hL2Ig2hb3onbdVQ3kwtz8XJFRZx
         bBvpjh5fA7PK0TdZKx5mLTrOO2xjcamcpMDXbG3c3KPrN5M6OjS19klcurh5lS5DSjNI
         fRHMRwy6ragQSzHhEaqUyPIZv3ODjFitWYJJvoO/mEfhaF31HaISFj1ibS2WynWIbAwT
         MxfS/jZ3wINMC3MnOzKoziA8AOl6XSOCPFYk1msUAYARR/TNR1NOyBYFido2WNUvHS8v
         gGkp+rUYu0c4eI2VkhlT9vvGZszSQXkhtIGaORb7bRS44mWfj5qeg/DhuzKfutNpSqEU
         7TAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237744; x=1797842544;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qJHsnQLFqLsMoxV11MoRUUxswOiVDOAep/8x4bcQO7w=;
        b=TJHaBIHonOqFdnU4FalaTb8KXbx3VYZ1a09OIFEsrGpsJNEYDIH+yd1F/XZRhGNj5H
         kvlj1AKYMa/zLrJaBSfLy9d9YkdPOx9bRUpct4ZhK0MGvpm780DDYSQLXNvLtJRHNBUI
         c+HYMLqVhttc7RpM4UZ1cmaPcDbiJosyxPlcEr7/7W5KwhtXgir2CIEJxz8dLzXct6EV
         ddqbSbouVkKsZiMCA6PyLhQqyl0M/UV+blaYSa6K5xH/zk60Sj3+OD5N7/GrjbvtW9/P
         a9UVua7k1w2B7C1FV+eYhfouCgPSRoUO8LVvF50djQiPpirPU0VS/PHLGdvlhHETREh1
         pk0Q==
X-Forwarded-Encrypted: i=1; AL+hErENKbNIAiGimNCo6DbJ/BKv1oBa8hsi8uzCpudIOQp97eVMggmpkR8f8UcuGTO3uFfFgmy7arkiqB26VQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9y1fJcWIXCQw6WbMZA3SDpBNg+V+5cFcYw8n9hA+6UBkeGy9vG
	LaWNwYsoD3zJtqYAoihyqFyPbVljZbM9THziZ+v3C8bFn9boNUK7zk/F
X-Gm-Gg: AZFdTZck+ZFmrLNUTxHV+tgIfxMpk1/rbmEP0VJnP9RjJsBHK/jMhhKq/wPqPflJebP
	z0qDbV0WuXKNuNcJVOlCHFfdquAP5p8EVUALiWbiSfvD1VFA5VcOd0kzCxygN3JddfyHW87UjB5
	wmdDbTUj/iEHcbGEtwcqRldRxG0tZ209Kp9/hxIBcRdF2H0yeV3cR0cXj9ZM/qqHLb3mju0hkMZ
	/0u2CXT3RVJrmN3Gg8AXmyR669hjGW3D3nln7mneUQeYiURnkeOhbhz1jtD9fYk6jjKgJC5ISlu
	evjChwKqUanqsd3EF+HjPWq5kbdPDEq8EnwA07yNk+rC+LpvBAcIlzSK/HcDBPUMtJGDYKYDCIq
	gjGww6Fo7t1yvVJ5WROeJJ/ttEEYF9XWl9EkTk1E1K2iQe/lF4+jbN/X09YxG0oTZK3uJbGEwBt
	AJoJluAY53fbUEWjnmdZ8u4c4mm71EZLwZJ+M97f4j9lDeOz/gYrxFVA9CUw9i6qNLPGuVrILbi
	STGpzSJzsuRmD+aZypiSzDZ9IaXMjAmKQtIcbczIudTHiNTCuRyyt7oKrlOxtcYp3NCw9+uKtII
	Ahr3HC6FkfJhk9DEyx6I1dS42CeLNxmii+qbmUoc/oO16xiU/Yy3ITtESYTAnuqqY9TH/DnhryO
	Iw7mU3lkWrVdY3XoGw22IzYcPxZEJj+OgzBlCeh5uGA7F0g6BdXAA4CJZcBxA9ZU+ydoIGufwh9
	N4a9zDW8KFcGMi15ms5L4T9+8GRc2x4bUcOe4P++mZG53mgZvzRs3YBLM4FIFkLDzRwY/IaYv1D
	ktY
X-Received: by 2002:a05:6820:151a:b0:71c:4c8c:eef8 with SMTP id 006d021491bc7-71c621f5f50mr6146840eaf.5.1797237744160;
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v13 00/12] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Date: Mon, 14 Dec 2026 01:42:15 -0700
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43U227jIBAA0F+J/LzE3I39tP+x6gOXwWGbWzHJp
 qr67zs0qmo5XWslSxYxHMIwM2/NBDnB1AybtybDNU3pdMQBEz82jd/Z4wgkBfyh4ZRrRjkn08U
 dUiE7zTS52FxITPFErox4ZaMPEZR3tMHl5wwx3T7sX0/3Ma79Db5Ur87Ypamc8uvH5ldW531uI
 /69DT6UgLTCWeDgrPk5Hmzab/3p0NRtrvx/IY6QjVT1QlGphVpCYg7JFUggxI2OnjnjhWdLSM6
 hbgWSCAXRAWUmBmr1ElJzqF+BFEJKOCmEBefiQ4z0F4TSCqTr0erFOiG1o34JdXNoLdgdQr4HL
 k3QRj3GyMwhtQIZhJjECwncMSPdEurn0FqMeoREpKLXLFgwdgkx+iVxunb/jNb/ZPvoZOz6bzK
 JzZKb4+wVqmZ3BBG8cEJ1jwFnfE6xNarmt7NRBau8oDTOqfd7QWZ4uWDNl3uVNs5OQPA7isMGs
 zna0GlnhA9aR2WMNiYKB4F30su+c6HXXVcr+WNhyQDDZlfKeRradkxl+wz5CPvtKY/t+eLayR/
 afTpebu39Q53TjhnG511byusWhxt8kyPcSjNvQMNmWc61bdk9MVxhxfwhIWHrOuV6bhWZNj0Eq
 qwZsGK+deR3Tr6VnEayTxFKOkDFZLQ95hrtLKgBG8LT51ldtke/q43sHsX24QJE8/7+F7488mB
 fBQAA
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

The first patch fixes RX trigger selection for the two-entry Airoha
HSUART table before the series widens the sysfs input range. The rest
of the series prepares setup error propagation and platform callbacks,
shares the 8250 trigger conversion, enables callback-based sysfs controls
and adds common DW setup and Allwinner bindings and driver support. The
SoC DTS changes are deferred for a separate submission through the
platform tree.

This series applies to tty-next at c1bfad76b83c with the DesignWare
BUSY-safe divisor fix v5 [2] and the RX trigger callback-lifetime fix
v3 [3].

[2] https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/
[3] https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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
James Hilliard (12):
      serial: 8250: stop at the first unused RX trigger entry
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
 drivers/tty/serial/8250/8250_dw.c                  | 149 ++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.c               | 115 +++++++++++++++-
 drivers/tty/serial/8250/8250_dwlib.h               |   4 +-
 drivers/tty/serial/8250/8250_lpss.c                |   4 +-
 drivers/tty/serial/8250/8250_mxpcie.c              |   5 +-
 drivers/tty/serial/8250/8250_port.c                |  27 ++--
 include/linux/serial_core.h                        |   2 +-
 9 files changed, 277 insertions(+), 35 deletions(-)
---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0
prerequisite-change-id: 20261023-submit-serial-8250-dw-divisor-v1-5f1689ed05a8:v5
prerequisite-patch-id: 17e55383e9d50a46fc5f93a8df2be4a8c7d0d067
prerequisite-change-id: 20261024-submit-serial-8250-rxtrig-lifetime-v1-4fa940207ae5:v3
prerequisite-patch-id: 11d3ff7d8296c899d88f7a9d810399040a2c9374

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

