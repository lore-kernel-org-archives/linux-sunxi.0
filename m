Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985622;
	b=msWjNcCE0iTUa9IthqsizCG2T8HEhHcSYx1XRg3WxBCT5cjUbze1eix9K6+fL5FEl5bz
	 GpFbPHL/zpV0zIzHVVlUhZx1mYad0aD6KCaFRX4ixcI6JZ7WMiPgbsSLyystKJeh26Zb9
	 vowwotbqBcVijG/DsEJsu6j71Ld7a9X4jN6KLnqYniL1OhPprLU5WNuN6C7s2Uy0w6Yiq
	 drX2fdw/dA+utSrqMWu9LGX2ZvJKWNA0q2wtvTu1Gru4vNYTPk6VF972kOjYUDq9DKLPm
	 YzuO1fjH+i+KTHJcTKK2rVN/iWn7PP5hlBWHd5Ez2SOBMH5NgAd3IX3bA8Mirwl+/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985622;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=I7cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=;
	b=hIRLZEDxfWqzHQqGlSaAKID8217zlgtSDPm72EnN7JypxGq+b7r0+9b79RgF6ZBMMtoC
	 y6j3MnoAvJjTdE6EP1vsYhTZLR6GjGoxk27TIZynt/Kg1NU+Kf/eXUon3SXBDx7F1ulD8
	 8NJOtDEnNrns6na1CMRZJG3HCidZbhuxWahTUKDte5OqdgElZ9LieAZkOGzmsOGzm8r7D
	 elAtm3xqi6KoHkYVWJ14UwMa7OKChmVU4eErMc8wGShR6/ohinyLxqvKmV+GKGriV2TyO
	 72mp3RddcNjK/Cyex3AghOjL5AlKrG1SLLn2qgiVvdDO04/zNatjcgT1qy87TyHCG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUU+S8lI;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1AF606A31A
	for <linux-sunxi@lists.linux.dev>; Wed, 23 Dec 2026 00:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUU+S8lI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I7
	cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=; b=RUU+S8lIxgXSyQnjL2
	TYMKwd9XqlrLZkfFd+tqbRm6t+s+ulvVUtK70iWuhqnL/hVPfBVLCnHFASgkntY0
	k7V7GSEZzW4D84GS4aACMPuZ/Px6KwaS2HzpSS2cwoJTE0n3lPhcsDcKbG6Vf2Me
	hJfLkKnw/fPM8E8HBEbOS+Ivo=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gyFStriynuRg--.46555S2;
	Wed, 23 Dec 2026 08:26:27 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: sun4i-usb: use dev_err_probe for reset and vbus regulator
Date: Wed, 23 Dec 2026 08:26:18 +0800
Message-ID: <20261223002618.1899012-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD3H1gyFStriynuRg--.46555S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW3XF4UWr48uw48uFy7Awb_yoW8Ar15pF
	4DKF12yF9ayrySqrW7J347Z3WrKw1DKF4xKr48Gwn3XF1DXFsrur43Ka1j9FZ0kr1kGFZ5
	JFZ3Xa4jkFZYqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0WlkUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hP2K2srFTNzhwAA3y

Suppress misleading "failed to get reset usb0_reset" and "Couldn't get
regulator usbN_vbus" error messages during deferred probe. The PHY
driver correctly defers and succeeds on retry, but the bare dev_err()
prints an error at KERN_ERR level even for EPROBE_DEFER.

Switch to dev_err_probe() which demotes EPROBE_DEFER to debug level
while preserving error messages for real failures.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.  Compile-tested for arm64 (phy-sun4i-usb.o) with GCC.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0..dc69e6d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -791,19 +791,16 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 		if (IS_ERR(phy->reset)) {
 			if (PTR_ERR(phy->reset) == -ENOENT)
 				break;
-			dev_err(dev, "failed to get reset %s\n", name);
-			return PTR_ERR(phy->reset);
+			return dev_err_probe(dev, PTR_ERR(phy->reset),
+					     "failed to get reset %s\n", name);
 		}
 
 		snprintf(name, sizeof(name), "usb%d_vbus", i);
 		phy->vbus = devm_regulator_get_optional(dev, name);
 		if (IS_ERR(phy->vbus)) {
-			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER) {
-				dev_err(dev,
-					"Couldn't get regulator %s... Deferring probe\n",
-					name);
-				return -EPROBE_DEFER;
-			}
+			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER)
+				return dev_err_probe(dev, -EPROBE_DEFER,
+					"Couldn't get regulator %s\n", name);
 
 			phy->vbus = NULL;
 		}

-- 
2.56.1

