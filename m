Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533922;
	b=pGYe7S9uKvI30XaBoLEzaAfpPqdsH9uPGh9KqKsWCE545zzlcB/IkAoNFNu62q2QLB/v
	 0XokjDd0/LFlJ7Vq7OsHVc4AijIevEqALwvGsUSzHVve9N08vgP4kebpmFNWSsC1aOL2O
	 Fcl20JlRAe8SqCVV9FHDzNqtX8kK+mStlX3szZkIncsRwpPMT4BgyruYKtJ8FbfKB+C2i
	 OwfdhvS2BoR4HiPY5Yl+GwpJyRucQt6woDg2pHnTlLKkCco8emPv+yq/1J/Xb1OiKLYim
	 2UMvdjTkQoHaPWp5lFaC/1dKbqytd+mCOwbodSskkLCH17oR7jZMjXk9B4xpYuVaeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=eU8PPmmlMC8aIUrg3lZontm0LkIyYsel/nORNoSDj0k=;
	b=Yau1lcLqRTyO3gvVNMuWNN/gFyIDnPkgVrXDDafxNZwNtwXoKXQ0+YTGvW1KK11LNn4/
	 cxsKvs4WQg9ALJYikigDDbcDdiCKbrKysURNCloVAmfbkSUmkOuPU+ph7/zTJAXJfXiSv
	 quc1w8Qqx549KyXP7+ynhCrxpLmDsGEimdvnFK+dCBsquKIfIWrsbSyHG8r/9NHZ+0aV3
	 JAAnngFB/yiRh6PIC4VSHtDsAemVVYGH05zq7JRySCP7Zogk3RkqQdErvfGm5nTJXf1Cq
	 RPpwVLmJNGktuqcYT/Mp7yoZLEunBEeoA++raIsCozlISpR/HUmL2Kq33a+ugBsn3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKA379dq;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAA3606A32D
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAA3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKA379dq
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-720bbdbdbd2so535257eaf.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533920; x=1798138720; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eU8PPmmlMC8aIUrg3lZontm0LkIyYsel/nORNoSDj0k=;
        b=CKA379dqsxGTO/6Z6Mj/ry5fLz7b9s1M017sWASrh/a0MWfrmqzbiGnzbG78kzDLxM
         02K95iCAZA7Q0UzR1vLUo0/c0EWJayl8Jt4bbE2aLnmfogw3kp6T7hikKms8AEFjo+pq
         +e4cIE4xHaZIVGaRNJR3lzXJizbw9G+DksdS4O71F7490nIC84zTvv53t4u4ltw/y1Xf
         IcCHkZ3LEPOQekcRYOb08Nyi7IZp4GAfgKkziMx2Yi41DtmBXBXglQ4U2bKoVnaLGrpN
         ID5xfAhBlzWuchLW8meiUPO4JYj75+MQNhEhgYgTv+SQWTujN25S+1HaG4BoKRKD2ag0
         /rLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533920; x=1798138720;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eU8PPmmlMC8aIUrg3lZontm0LkIyYsel/nORNoSDj0k=;
        b=q42z5JXB4mFe1T4nOWJgE2eGf2VdCmmd8KNa7KJW2ztwuq2E4zyf1BvDT1YpLegaN7
         RzJOcBJA1fW1NEKSkpZPubEyEGMmCpMne1j5HDIHOX4KDk6XvTG0PtB9CAzpjSYURsfK
         A/sGIymc2DKdoLpNV46BhJeR+hkI0SWbaO9bl9JAFIwcEf5x69fMFlJEc3GrCnsF6SnC
         GkspX/ZDFMTQWsUTy15cPbsFMCDWcJzP5H4XAbTUiN5UDJqGPCd7YnyBp3TXxvZ4pZa7
         xFo+saXRtjELEGJdngQbCtiTGBGcah70GSyvuXkcMcHSzPtr+FZTkLbEgaXsgziD3g06
         qRKA==
X-Forwarded-Encrypted: i=1; AL+hErGCcc25yRR47/dleeMOricQ2tFIWJbh8gtLOYBhpqCUmupjqzP/WPCSwr74RGk8HFfLubZNOyj8ioLyiw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHA1ZhLP9Mb2Bv5m0MTqKi4+hHxzlrLK/OvehhA8h73atqfYGZf
	9cqQX1QTeU5alkwvskFhYNO7Vun81jlUHHMStA3i3wQwHyk9B1WBW13V
X-Gm-Gg: AZFdTZfUxglFCvIogfpzW7b/KAqUvkBH+hUC9QPveiMlU4bEwyU+PAsxaRE2ufyu3h6
	kDrWv0oiNVyPgmXKI8ZmbFyqgscMfjWctwSYA7gaZs5ojpotcLa3LGXwfgBGOVJJvHY1RUFZFcf
	A9t0Wt9uDwxIpx9cOx3+PIBYkhH3dbnwZTlNLoJTqgSFU5f9ZumiqfW+iUNaZJrAT5bobr0KmhY
	wg0AUEWll0wttyZ/n2fsMzPAFxsDtxYmgLAxRrBZ2nSI7uEUD29WhxnkTYmTLqk7TrDg9qwWCXI
	By/5Jj2FiiF+88a/+fQoFd26CpCZDbG3mpLAwAhJTwXXwRK4+U8dGbdmVIa4Op+Glspdph5+4vQ
	f9Bd/v9rp6g3VeHzUefhTYuDxpEWd2Lp7rknr3F6xl/fBbVulbVrWseSU+iEN+KnQOuO5WB5bmF
	8WXKa/FCC/B8v4ePwKUl1R8z5cO9oxRnbie3n/vsUv8/zdlMUONVwBj0veydh1QFfUBTauFBHI3
	T6Ma3P9ZTMGoEoKE20FP5p+fCLstIVjIX2+2a6/6VJlZUMtOKZse9Q3+KKOgApzItusetNFiheu
	7HSuziHRUVcua1EhnJ/HYY89740heQGmNgkqSqOJULf5lf5BaQfPpMgO0s7InHMCcjesOeZBQkO
	3OH5eQ4KX0lQwJ994BT7OgrSQdIu9CKDO+qWb4zJEToNkLO8ydEe8uzNkkN1RGWilKc7p1Y7aa7
	9MUxHeomisvS3V6jo1vCe2pntMr2PX6vrjBBkxk2gJBcE51derdg8bK0SqPlc7LqYw/x+6rux4t
	Ys=
X-Received: by 2002:a05:6820:60a:b0:724:ade3:9608 with SMTP id 006d021491bc7-725cd414cf0mr2104987eaf.11.1797533919989;
        Thu, 17 Dec 2026 10:58:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v15 00/12] serial: 8250_dw: finish RX trigger setup and
 describe Allwinner UARTs
Date: Thu, 17 Dec 2026 11:58:31 -0700
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43U226cMBAA0F9Z8VwW22Mb2Kf+R9UHX8asm70Vz
 CpRlH/POKsoFFqrEhIyDGdgZvBrNeEYcaoOu9dqxHuc4vVCC66+7Sp3NJcB6+jpQiWY0JwJUU+
 zPcdUHzXX9WzGVIcYrvWd106Z4HxA5Syr6PHbiCE+f9g/fj7W9OwvdCl7OeIYp3QdXz6S33mO+
 0wD/05DB6tRGrAGBVrTfR/OJp727nqucpq7+F9IEGQCUz0oJjWoNQRLSBYgIEh0OjhuOweOryG
 5hNoCJAny0CLjXfDM6DWkllBfgBRBCqwEMGht2NRIf0EkFSCdPy031oLUlrk11C6hUrFbglyPQ
 nZed2pbo24JqQLUEcQlNcQLyztp11C/hEo16gmCwKDX3BvszBri7EsSrNR/zvI7mT5YGdr+L5P
 EF8MtKLpA5ekOCN6BBdVuC87FkuIlKs+3NUF5oxwwFjYULKniB+YJRxXy/x1A+s08cbmkSu3je
 caVAG0pzgX/R//eHtvEiL9n2onSY++orJmwTiPiYXdM6TYdmmaIaf+E4wVP++s4NLfZNpM7N6d
 4mZ+bx40c0wwjDk/HJqWXPS13dK5JTfEyULK3d/DiN//+BAAA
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The remaining patches provide consistent RX trigger controls for
DesignWare UARTs with large FIFOs and configure the Allwinner H616,
A523 and D1 families without probing optional registers that overlap
their own register maps. The Octeon UART also gains RX trigger
controls while retaining its special accessors and DMA selection.

This series applies directly to tty-testing at f10f7fa12987. You can
apply it and the 8250 DMA and RS-485 shutdown fixes v3 [4] in either
order.

The first three patches of v14 have been applied to tty-testing.
This revision carries the remaining ten patches and adds support for
the D1 family alongside A523. Angelo Compagnucci suggested sharing
the FIFO depth discovery code and confirmed the per-port depths on
T113-S3 [3]. The D1/T113 DTS changes belong in the sunxi tree
separately.

[4] https://lore.kernel.org/r/20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v15:
- Rebase on tty-testing and omit the three patches Greg already applied.
- Add the D1 compatible and share the FCC-based FIFO setup with A523
  (Angelo Compagnucci). Keep the D1 ports in PIO mode.
- Link to v14: https://patch.msgid.link/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com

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

From Angelo's D1 series [3]:

Changes in v2:
- Read the FIFO depth from the FCC register, with the A523 setup of
  [1], instead of a fixed CPR value with a 64 byte FIFO for all UARTs
  [Chen-Yu Tsai, James Hilliard]
- Keep the ports in PIO: v1 turned on DMA, and the sun6i DMA driver
  does not report a paused RX transfer, so 8250 drops its data
  [Sashiko]

[1] https://lore.kernel.org/r/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
[2] https://lore.kernel.org/r/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com
[3] https://lore.kernel.org/r/20261217100130.2445917-1-angelo.compagnucci@gmail.com/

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
      serial: 8250_dw: select port setup through platform data
      serial: 8250: widen RX trigger byte counts to 16 bits
      serial: 8250: share the RX trigger conversion helper
      serial: 8250: expose RX trigger controls for custom callbacks
      serial: 8250_dw: derive RX trigger thresholds from the FIFO depth
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner H616
      serial: 8250_dw: configure the Allwinner H616 UART
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner A523
      serial: 8250_dw: discover Allwinner A523 FIFO depths through FCC
      dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
      serial: 8250_dw: configure the Allwinner D1 UARTs
      serial: 8250_dw: configure RX trigger thresholds for Octeon

 .../bindings/serial/snps-dw-apb-uart.yaml          |   3 +
 drivers/tty/serial/8250/8250.h                     |   4 +-
 drivers/tty/serial/8250/8250_core.c                |   2 +
 drivers/tty/serial/8250/8250_dw.c                  | 150 ++++++++++++++++++---
 drivers/tty/serial/8250/8250_dwlib.c               | 109 +++++++++++++++
 drivers/tty/serial/8250/8250_dwlib.h               |   2 +
 drivers/tty/serial/8250/8250_mxpcie.c              |   2 +-
 drivers/tty/serial/8250/8250_port.c                |  29 ++--
 include/linux/serial_core.h                        |   2 +-
 9 files changed, 271 insertions(+), 32 deletions(-)
---
base-commit: f10f7fa12987c3a386076e23c3b85a1ded49de40
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
change-id: 20261022-submit-h616-uart-fifo-v1-c5afcdfe5cb0

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

