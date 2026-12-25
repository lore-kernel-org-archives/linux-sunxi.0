Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798207934;
	b=GzYmoFlSSj9m8Z+0GDa5a9SgrndS5basB8dblkkjJOKScsqN+o5xKm1NfEOt5MbOOBk3
	 cTnp6LZOSrM3jRiipTIcTLogpKKVPUxrWnWTcM2CKwg+braOOBUdBLMyJ51CyVd5Z1qxI
	 ViZi8uV7QRtSPzFALNz7H6MLdBxNGilshehiww0WhPikc+9keugJ/VEoCnTpVzrzbmSmN
	 VmnJx4CNVOK9opFvaU6PKhJHkNzSxR3KOPrIfZMh+CMe58T/tANEN7ZzHVy/pNNBSU44g
	 XPJzXZWEjUFHc2aTPHnd4wlGPrgM1BLXW71GN1mGN7geFjucqpiFelglTWnZ5VGDKkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207934;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7n48dmcbUlJ9P0YctjkNvIoRgs30Uy2JscPEvcVvoMA=;
	b=3cxLNcVpDKpZess2kXNq3N1a4Na15Z0K4Z35fOO/us6evXWhUCcI4sZr8q3PD2uouIu6
	 Ja5AxOZAChhLDnOUAVRQyAENrujwWreGLKlkxpa8eSD6iNm+8lITsgvBOoZd3xkeSLQ+Z
	 6iAIdAfLzUbHVVh5KgzpkLWf/MqR8Fv2WCno1leEoMikzea5fjnmWOQP4a4/AlSEs3wUw
	 DjRQMLBiAC8oBXpgPY/px2hWnx412bKLGMZlYq7wcEdhV80E/b7vJ+VS57fiplmcF+cPJ
	 jL9zOwOCqNgyc4qHrotMFCUs2243IHTq3oz+XTU7n3VV5Wz8ZlDYSlXX+NN6jt5DNNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOq8Ttd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24CD606A31A;
	Fri, 25 Dec 2026 14:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOq8Ttd3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798207934;
	b=Gb3GAP4B5VWQcnGpXyEe6lr/ruOcpVFB4bYNsRvcjrHGwwz/HDdCG6uREuxDlzK6IC9J
	 onB3prVS3s2ntnJ0kXpsolNsoNRB80XcircSER89+LrqxsJXkL/zgX/w2emxZbZDiHS5+
	 mPViw1vnn2qS1cu8FrRgW0M3ZChDgPwRDR70+44sfyQV4txHOl+k9qG+P+UsBknLZlVoA
	 0AolYTR9ClDyJa/08/cSyziBcvtuq+fAHOVKPmK7hS2AQg4/p6UkVwlZsNgtqm04XnYdM
	 +3oq+cOlCAfz8Meomyo6UZH3W2XE6yHwaLY8sZ/NOUpVVahhh7wDpWHTUdg4nxhjnTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207934;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7n48dmcbUlJ9P0YctjkNvIoRgs30Uy2JscPEvcVvoMA=;
	b=wtYtisCRbqL4lWSY7Xy0rNu8KQw6zOYZvLotnjOhyBPIUZungY2aQ9Zq1UPbtPOO5Jgp
	 QpcNrk8V+m8Njyoc2QaixeRWlkkV2D76lMAJuII+uKa34UzSKslVQOaQ8LsnMOsuHv+xc
	 VEgCcaAo7YJj+dejr86qGwhEPSALt+EiMQvaQV+sff8jrbD2hXfWU4Yu3aIUB+9fmJ7bw
	 DElUL0vubi0kaPfBgfhq1sU9v++PaawMe6mUGF3nLx3Bp8SLa+fmZvaxFPo/FLQBBzR74
	 DyBFUg3ZxQQ+2V5bwo4YTupHvUco0yP7sgY+HVw1MoOgCxdg6Xwwkhw5P4TVJGX3iOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0AE51F000D9;
	Fri, 25 Dec 2026 14:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207934;
	bh=7n48dmcbUlJ9P0YctjkNvIoRgs30Uy2JscPEvcVvoMA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QOq8Ttd3Ptf6Jm9mPNseKuovP25yL9kEG0qu5nXrOgcdqVQ33f5BdGNuPUafMjqMw
	 YVFduWPbL1UOr7xSskVUhGntPpLNVJZBheU0xEa02bjp8Gqmy26KlrQNPrdNznJXYh
	 yGWjhlpUKuGy/ZbJ4tYp0CM0zG5fnF6PW42hYfHioR3Fz1KS31iTpwKWJ1eHkQpbon
	 b+I/xHpPvhtbcuzd3QOlPP/d5oTIYFp+LhEk3h060KhNbJzEOP9qwDobL2ZsfUFo0F
	 LcMhiIpREvVBEs41/ZxpmNENWBvvKyCoQvml5CHLrQ90kf2Ovx5dukEc01arQPVs7Y
	 GVBS853Pc4odQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 00D6E579AD;
	Fri, 25 Dec 2026 14:12:12 +0000 (UTC)
From: Bobek Brzeczyszczykiewicz via B4 Relay <devnull+admin.roadbobek.com@kernel.org>
Subject: [PATCH v5 0/3] usb/phy: sunxi: Assert reset before deasserting on
 init
Date: Sat, 26 Dec 2026 01:13:21 +1100
Message-Id: <20261226-usb-sunxi-reset-fix-v5-0-e1f66b70555d@roadbobek.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OwW7DIAwG4FepOI8JgyGhp73HtAMQZ2XTwgRJ1
 KrKu5d0h1Ua2vG37O/3lRXKkQo7Hq4s0xpLTFMN+unAwslN78TjUDOTQhoA6PhSPC/LdI48U6G
 Zj/HMB3BCCEAUzrJ6+Z2pju/q69tPLov/oDDv1L5ximVO+XKvXWHf+79hBS54kL4zJKhHgpec3
 OCTp8/nkL7Y3rLKB0eqtiOrg6RhUM6gNdhy1KOj246qTq91QGUsjl3fcvDXkRLbDlaHRm8dKbS
 q+/PPtm03I9pxL6QBAAA=
X-Change-ID: 20261117-usb-sunxi-reset-fix-d1a0001440a9
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, 
 Hans de Goede <hansg@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Maxime Ripard <mripard@kernel.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, 
 Bobek Brzeczyszczykiewicz <admin@roadbobek.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798208001; l=4142;
 i=admin@roadbobek.com; s=20261117; h=from:subject:message-id;
 bh=l2cX1RTAK6NTBlmE3F9T+LR112wQxC8mPP5NUzjCtII=;
 b=Vlf2SxOqFyqRP7f9T4xsWOpQYqjVONXBRnddliTjj6Rr7zjn6NmlElkg/k/n4WlAOr/Gy0jBU
 Tj5GGpzMdkaAqsjd6nsazFjq00S49IxwDvOgy0RVNrYGwnsyZZtTlxG
X-Developer-Key: i=admin@roadbobek.com; a=ed25519;
 pk=TcWSTwITMylwCZLYbw80sv2LQx1zButqiT90TFVvhas=
X-Endpoint-Received: by B4 Relay for admin@roadbobek.com/20261117 with
 auth_id=1548
X-Original-From: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Reply-To: admin@roadbobek.com

When a bootloader such as U-Boot (for example with
CONFIG_USB_MUSB_HOST=y) initializes USB host mode and boots Linux
without stopping USB first, both the MUSB controller and USB PHY
reset lines are already deasserted when Linux probes them.

Because reset_control_deassert() alone is a no-op on an already
deasserted reset line, stale hardware register state persists across
boot. On Allwinner A33, MUSB stays wedged in a_wait_bcon with
DevCtl=0x99, Power=0xf0, and a frozen Frame counter even across
hot-unplug and replug.

This series ensures both the MUSB controller and USB PHYs are reset
cleanly regardless of prior bootloader state, and fixes a related
PHY2 clock reference imbalance spotted during review:

- Patch 1 briefly asserts glue->rst before deasserting it in
  sunxi_musb_init().
- Patch 2 asserts all PHY resets in sun4i_usb_phy_probe() before
  registering the PHY provider, avoiding disrupting shared PHY2 on SoCs
  with needs_phy2_siddq.
- Patch 3 fixes a pre-existing phy2->clk2 reference imbalance in
  sun4i_usb_phy_init() on SoCs with needs_phy2_siddq.

Tested on an Allwinner A33 Q8 tablet (Laser MID-786).

Signed-off-by: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
---
Changes in v5:
- Use fsleep(10) instead of usleep_range(10, 20) in sunxi_musb_init()
  (Greg Kroah-Hartman).
- Link to v4: https://patch.msgid.link/20261224-usb-sunxi-reset-fix-v4-0-efb9ae349374@roadbobek.com

Changes in v4:
- Drop the unrelated devm_reset_control_get_exclusive() renames from
  Patches 1 and 2 to keep the Fixes commits minimal (Manivannan
  Sadhasivam).
- Drop the unnecessary usleep_range(10, 20) from sun4i_usb_phy_probe()
  and update the error log string to "Error asserting PHY reset"
  (Manivannan Sadhasivam).
- Collect Reviewed-by tag from Manivannan Sadhasivam on Patch 3.
- Link to v3: https://patch.msgid.link/20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com

Changes in v3:
- Check the return value of reset_control_assert(glue->rst) in
  sunxi_musb_init() and jump to error_clk_disable on failure
  (Philipp Zabel).
- Link to v2: https://patch.msgid.link/20261123-usb-sunxi-reset-fix-v2-0-4e51d3a64964@roadbobek.com

Changes in v2:
- Use devm_reset_control_get_exclusive() in both sunxi_musb_probe() and
  sun4i_usb_phy_probe() (Philipp Zabel).
- Move the USB PHY reset assertion from sun4i_usb_phy_init() to
  sun4i_usb_phy_probe() so initializing PHY2 on SoCs with
  needs_phy2_siddq does not reset an already active shared PHY2.
- Add Fixes tags to both reset patches.
- Add Patch 3 fixing the pre-existing phy2->clk2 clock reference
  imbalance in sun4i_usb_phy_init().
- Link to v1: https://patch.msgid.link/20261117-usb-sunxi-reset-fix-v1-0-c2b76e0e84e1@roadbobek.com

To: Bin Liu <b-liu@ti.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
To: Samuel Holland <samuel@sholland.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Felipe Balbi <balbi@ti.com>
To: Hans de Goede <hansg@kernel.org>
To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Maxime Ripard <mripard@kernel.org>
To: Kishon Vijay Abraham I <kishon@kernel.org>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-usb@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: linux-kernel@vger.kernel.org
Cc: linux-phy@lists.infradead.org

---
Bobek Brzeczyszczykiewicz (3):
      usb: musb: sunxi: Assert reset before deasserting on init
      phy: sun4i-usb: Assert PHY resets in sun4i_usb_phy_probe()
      phy: sun4i-usb: Fix phy2->clk2 reference imbalance in sun4i_usb_phy_init()

 drivers/phy/allwinner/phy-sun4i-usb.c | 19 ++++++++++++++++++-
 drivers/usb/musb/sunxi.c              |  5 +++++
 2 files changed, 23 insertions(+), 1 deletion(-)
---
base-commit: 666539eecdf4db623f5e3c3e55cf9f2dfad24aa4
change-id: 20261117-usb-sunxi-reset-fix-d1a0001440a9

Best regards,
--  
Bobek Brzeczyszczykiewicz <admin@roadbobek.com>


