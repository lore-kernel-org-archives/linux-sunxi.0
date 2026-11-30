Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004532;
	b=uEvaCuG+XYodnU1iMMY2dGI4BuLSdg/S90Q1igcvphRjpHOU+xj6FHqAowalIHw7Szd+
	 V3j0Za18i0BZ3FkHkUIIaxnk0rNbNHGhGrm9y6bW7xSTFQ6VpI5ZeMrZ7LfIP/XbuhY+W
	 ehtlGNrUztZophVVCFEeekToX25cZjd68+FbSjTOuAW+ob0WyiKG9P30/tnqRKTKgWUb2
	 nYID+ikHXxzxIqkDdTMGsui6sio7RosFRsdJogk5MPqPqqzkQokHaNPg22/wTmeWBVoUz
	 im3O07Td+6dwHc+Q7X/JypZbY+07rkMD1AbC/R+DoKVQr6THyd7mTnE27N6RcC5r5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004532;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eljgfnAwIuhK67ySWoAfjHKVw/ixo1hcDIAj6go86kg=;
	b=COhKQ1q0aHuDCTyvDek6l1Zjf5TFzphcu0MalSRMzK/pXfFCLLgGFn4FJK9Xe4IUunEb
	 gQOF5dCUxCn7gkI5CpxdIl5j8u6yIQbhOyckgvY0isW5gxMlvYAaeVegQ1K39/Fn70Q5U
	 STHs7iNB/NtHzvEoHd4x7Sm84DHlf3vjRPEOQi4n0b+0NgkOffeCkihV/SEZ6FfhXYoDr
	 nJT47Q4I9gCsd/DylD4BF6HoMkrw9SN4U+Z/JbOExo+h6eGm9dAkyjNPoj0qMb1eU7nsZ
	 fqK5X2t6g2AtsyNLjPZwv7sI92U5XYdKbyHpmO0WnlDk9JkVV2fshbfcVhvQajAivlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zV6rijsA;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2477D606A31D
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 02:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2477D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zV6rijsA
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 7C4E74585C;
	Mon, 30 Nov 2026 13:08:44 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eljgfnAwIuhK67ySWoAfjHKVw/ixo1hcDIAj6go86kg=;
	b=zV6rijsAOFRpwNn4CD3cmoKMmOCSg55YYaBxMnZaJusVAy4VOMWdfAA4XTq+H6biQ90Spe
	8CoW9+Kd6Vgz6fB+pwXzKr3kZGv6NSHBcFSUoxVXn2y7Bo1DIdOi3N9TYmT4ojxr+TlNge
	K5yosS0mmiWmRtKEUk7NSGTXc8/aQOBfAivbr8npjPITKRLq9AIgQF9y97g8b/DGLhcBl3
	svjZVerZtlGewkFqZWy7wrNrepb9mmCBH2i86OdhiMDSCw0gbEKAokFwsqoBlXPjeBAjAl
	PDnp8k5/+0RFnDQaIbW7I8KBRYoIJ2xksewKEAppNppFDA242NCssuB+ty5Ptg==
X-GPT-Reason: legitimate; the message is a technical "RFC PATCH" regarding
	a Linux kernel driver (drm/bridge), which perfectly aligns with
	the personal/professional context of the alastair@d-silva.org
	mailbox; the sender domain (d-silva.org) matches the recipient
	domain exactly, indicating a direct and trusted correspondence;
	there are no marketing elements, urgency tactics, or external links,
	and the content is a standard software development contribution.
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
Subject: [RFC PATCH 06/13] drm/bridge: dw-hdmi: Export dw_hdmi_phy_enable_svsret()
Date: Mon, 30 Nov 2026 13:07:51 +1100
Message-ID: <20261130020758.3593663-7-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Export dw_hdmi_phy_enable_svsret() so platform glue drivers with custom
Synopsys Gen2 PHY setup sequences can release the PHY from low-power
retention mode before reset and I2C configuration.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 3 ++-
 include/drm/bridge/dw_hdmi.h              | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index d63cd7a9f243..5a5c72f6e68e 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -1446,12 +1446,13 @@ static void dw_hdmi_phy_enable_tmds(struct dw_hdmi *hdmi, u8 enable)
 			 HDMI_PHY_CONF0_ENTMDS_MASK);
 }
 
-static void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable)
+void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable)
 {
 	hdmi_mask_writeb(hdmi, enable, HDMI_PHY_CONF0,
 			 HDMI_PHY_CONF0_SVSRET_OFFSET,
 			 HDMI_PHY_CONF0_SVSRET_MASK);
 }
+EXPORT_SYMBOL_GPL(dw_hdmi_phy_enable_svsret);
 
 void dw_hdmi_phy_gen2_pddq(struct dw_hdmi *hdmi, u8 enable)
 {
diff --git a/include/drm/bridge/dw_hdmi.h b/include/drm/bridge/dw_hdmi.h
index 8500dd4f99d8..484a909b9fbd 100644
--- a/include/drm/bridge/dw_hdmi.h
+++ b/include/drm/bridge/dw_hdmi.h
@@ -213,6 +213,8 @@ void dw_hdmi_phy_gen2_pddq(struct dw_hdmi *hdmi, u8 enable);
 void dw_hdmi_phy_gen2_txpwron(struct dw_hdmi *hdmi, u8 enable);
 void dw_hdmi_phy_gen2_reset(struct dw_hdmi *hdmi);
 
+void dw_hdmi_phy_enable_svsret(struct dw_hdmi *hdmi, u8 enable);
+
 enum drm_connector_status dw_hdmi_phy_read_hpd(struct dw_hdmi *hdmi,
 					       void *data);
 void dw_hdmi_phy_update_hpd(struct dw_hdmi *hdmi, void *data,
-- 
2.53.0

