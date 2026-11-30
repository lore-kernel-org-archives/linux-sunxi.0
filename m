Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004490;
	b=p5KAcI+qy2GBkczK3r0Qp+S+1t2OnUAq8ZicXCmB5Y6SzmBNoa0iUWhnw5G5zYQEOH6B
	 Hj0opydlRH+tEaP/6bf0NfdxBwIfwihVVwBBcs5xEUJZZsVcMU8hj8nFcDEexKe+53LLw
	 HcqfcjzeK7JhRz5unsvG3L3F8+pzgxrOZe6yDSiQlzunMHpvjGI9KcqBFF+qOb7tWQNu8
	 N1xdc7Y3Lh0Y04nrkGktGSZk+3JI7UI5ERZ+SpLWD4Y+SEK5+YBsKlIqmWY8z0U09Qzu5
	 9ETSDe5CSiZlhOQz4W5lqjOva0cDRkJIZ0fGjmHPE7NGx9P6TR8Apt7mQcf6YQral/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004490;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oBWY7HVNsQFT9Lq1k0Ck8dvjhcvwbeaBnT8TDqIxGUM=;
	b=gRvoEOXNpPSuGiroMqcEdgLUYGR5tZpwI6ltMhwlStMoD5sEDCPWbAdruK/cczOmbOAn
	 qFphiFFzviqgvx53ZHUxepgLZ0uLYY4A5nU41MuvMsvL7RI8Q12rkt3VywdtsI60kN8rz
	 Tc22j5eaNtFb36gzN59GWKkqScg5gyueUhjLn3B9C1fh1Y6ozRUjJVfRi6LpgZCW4sKs6
	 mnrMgrgFKa3e8HmRvkm0m5GPB744OWaMbocd35Pcmre8+I+rDXKWoG3DigR+Fj2ZxByp1
	 wq1qA/WpwqUxtZvqm9AsjnverTuN6b2acRBrtwr3AcLYBQyoi/zPUJC+dXYW4MOOx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Al8WkNAO;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F99606A31C
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F99606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Al8WkNAO
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id CBC9B411A9;
	Mon, 30 Nov 2026 13:07:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004478;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oBWY7HVNsQFT9Lq1k0Ck8dvjhcvwbeaBnT8TDqIxGUM=;
	b=Al8WkNAOlqyX2HMuSc8MWab+9/paljscCHNNuhI41JFKQ5uMClYhfbVT9cQi+nNRbfFqqF
	V1ADY6vCQ8/oTWrdJMLzypYhVinqAlQsc6qLcsCIjEFw9sBqtSUeXQrsQ0f0KqkuT4skxu
	Lv7b+37qQVUYY2HLU35+/KnyWpVi1uPiJ/yc0zzPNX0Pa6HqwI9ADUzUQJF1eIQ+QLlBJT
	M+stUpzCQBazVrvhFZmkhByf01rtOt3m+etDdK/xQq30JHrS2ykwnDXRYb6hp4u2xj4s+H
	4jtf5k/JQVgCVUcYYI3xxHwR7T3jfJOnsXB/WjSkK44n0kKwCTfuZMrvwwLLgQ==
X-GPT-Reason: legitimate; the email is a technical software development
	update (Linux kernel RFC) that perfectly aligns with the sender's
	domain (alastair@d-silva.org) and the recipient's context; it contains
	no marketing, urgency, or suspicious links, instead providing specific
	technical patch details, file diffs, and references to the official
	kernel.org mailing list; authentication is consistent as the sender
	identity matches the content and the URL domains (kernel.org)
	are well-known and relevant to the technical subject matter.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 00/13] drm/sun4i: Add Allwinner A733 DE3.5 and DW-HDMI 2.0 support
Date: Mon, 30 Nov 2026 13:07:45 +1100
Message-ID: <20261130020758.3593663-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This RFC series adds Allwinner A733 (sun60i-a733) HDMI display support:
- DE3.5 RCQ DMA commit helper, planes, and mixer support
- TCON TOP1 and TCON TV0 support with runtime PM
- DW-HDMI 2.0 and TOP PHY support with system-control RESCAL calibration
- Device tree bindings, SoC pipeline, and board HDMI enablement for
  Xunlong OrangePi 4 Pro, Radxa Cubie A7A, and Radxa Cubie A7Z

I am posting this early as an RFC because Daniel Golle expressed
interest in collaborating on A733 display support, and we want to do
that work in the open. There is no rush for maintainer review while the
existing A733 patch queue clears.

Tested on Xunlong OrangePi 4 Pro:
- Cold-boot HDMI console (1920x1080)
- X11 modesetting driver (/dev/dri/card0)
- 60 Hz VSync page-flipping (modetest -v)
- Multi-plane hardware overlays, alpha, zpos, and 10-bit RGB (AR30)
- Dynamic mode switching (1920x1080, 1280x720, 1024x768)

Radxa Cubie A7A and Cubie A7Z HDMI enablement is schema- and
compile-tested only.

Prerequisites (not yet merged in linux-next):
  [PATCH 0/3] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
  https://lore.kernel.org/r/20261125124407.4098345-1-alastair@d-silva.org

  [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
  https://lore.kernel.org/r/20261127080625.1982574-1-alastair@d-silva.org

  [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain controller
  https://lore.kernel.org/r/20261130005242.3366676-1-alastair@d-silva.org

Alastair D'Silva (13):
  dt-bindings: sram: sunxi: Add A733 system-control compatible
  dt-bindings: display: sun4i: Document A733 DE3.5 display pipeline
  dt-bindings: display: sun4i: Document A733 TCON TOP, TCON TV, and HDMI
  soc: sunxi: sram: Add A733 system-control RESCAL support
  drm/sun4i: Add A733 TCON TOP1 and TCON TV0 support
  drm/bridge: dw-hdmi: Export dw_hdmi_phy_enable_svsret()
  drm/sun4i: Add A733 DW-HDMI 2.0 and TOP PHY support
  drm/sun4i: Add A733 DE3.5 RCQ helper
  drm/sun4i: Add A733 DE3.5 planes and mixer support
  arm64: dts: allwinner: sun60i-a733: Add DE3.5 and HDMI display
    pipeline
  arm64: dts: allwinner: orangepi-4-pro: Enable HDMI output
  arm64: dts: allwinner: cubie-a7a: Enable HDMI output
  arm64: dts: allwinner: cubie-a7z: Enable HDMI output

 .../allwinner,sun4i-a10-display-engine.yaml   |   1 +
 .../display/allwinner,sun4i-a10-tcon.yaml     |  19 +
 .../allwinner,sun50i-h616-de33-planes.yaml    |  13 +-
 .../allwinner,sun8i-a83t-de2-mixer.yaml       |  46 ++-
 .../display/allwinner,sun8i-a83t-dw-hdmi.yaml | 142 +++++---
 .../allwinner,sun8i-a83t-hdmi-phy.yaml        | 148 +++++---
 .../display/allwinner,sun8i-r40-tcon-top.yaml |  44 ++-
 .../allwinner,sun4i-a10-system-control.yaml   |   1 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  26 ++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  26 ++
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  32 ++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 186 ++++++++++
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c     |   3 +-
 drivers/gpu/drm/sun4i/Makefile                |   2 +-
 drivers/gpu/drm/sun4i/sun4i_drv.c             |  10 +-
 drivers/gpu/drm/sun4i/sun4i_tcon.c            |  74 +++-
 drivers/gpu/drm/sun4i/sun4i_tcon.h            |   8 +
 drivers/gpu/drm/sun4i/sun50i_planes.c         |  98 ++++--
 drivers/gpu/drm/sun4i/sun50i_planes.h         |   5 +
 drivers/gpu/drm/sun4i/sun60i_de35_rcq.c       | 220 ++++++++++++
 drivers/gpu/drm/sun4i/sun60i_de35_rcq.h       |  44 +++
 drivers/gpu/drm/sun4i/sun8i_csc.c             |   3 +-
 drivers/gpu/drm/sun4i/sun8i_dw_hdmi.c         | 114 +++++-
 drivers/gpu/drm/sun4i/sun8i_dw_hdmi.h         |   7 +
 drivers/gpu/drm/sun4i/sun8i_hdmi_phy.c        | 333 ++++++++++++++++++
 drivers/gpu/drm/sun4i/sun8i_mixer.c           | 200 +++++++++--
 drivers/gpu/drm/sun4i/sun8i_mixer.h           |  31 +-
 drivers/gpu/drm/sun4i/sun8i_tcon_top.c        |  61 +++-
 drivers/gpu/drm/sun4i/sun8i_tcon_top.h        |   3 +
 drivers/gpu/drm/sun4i/sun8i_ui_layer.c        |  12 +-
 drivers/gpu/drm/sun4i/sun8i_vi_layer.c        |   6 +
 drivers/gpu/drm/sun4i/sun8i_vi_layer.h        |   2 +
 drivers/gpu/drm/sun4i/sun8i_vi_scaler.c       |   3 +-
 drivers/soc/sunxi/sunxi_sram.c                |  18 +-
 include/drm/bridge/dw_hdmi.h                  |   2 +
 35 files changed, 1736 insertions(+), 207 deletions(-)
 create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.c
 create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.h


base-commit: 3ce19e522a53b81f208b340b30534515f7f12b9c
prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
prerequisite-patch-id: 4a4aed175e3d69b1962a9225cd0eb47cdad600fc
prerequisite-patch-id: b302709123a938272f5ddc8f88e269c0ef3e7cf3
-- 
2.53.0

