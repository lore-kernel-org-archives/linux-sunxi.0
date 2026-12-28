Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454397;
	b=RbUfmeClAilcv/qn+BMHTLvouo6BjMS13VfF+PIbMzGgDCuuYXRChZDSQsUhviNT4TqT
	 UoI/DXKsepbmC7toLHC3DaYpvvOxL7v6huOlpoyDL8Z+TSDCotpZ4orEgvtNUgjnT6cQy
	 q44hRem0jeKh/1jUd4Sl2EH3kH1UMZfIpZrk98Xs27cI7FY/TAJMHXg407iIlaKQiblY9
	 moRQGHI7FUNrYkkD8v8jHeoRX15U0U+bBr5e83NFg1Pi/0n6uRgeUSQlXseqQUxkCqUfl
	 9ffcUvE2oF0zUKy7vzYexRwLK5KwhQnVkK8qDUYWDL++oIcQZn9V3J7fHzlaINMc7YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
	b=P1CbMbPSB/Nbx+CoH9l4ECAa5HAbWrU8Phi+X8MXnWmM3qbgsfXhastlWs8ZAM84KjVS
	 nQRFxkjFyr2KzqimLMaHlBRShfn72e0IBKQuJXWyEp+8PC6366XQ8TonOVyg/ZFZDM5MX
	 Y0P+QQHOM9Xuc8uE23mkp6tJ57KAyGwPQfo4v1f7X1i5/8tPVww0BKYBhrd+ttizK3fE5
	 AcBNWChjQTax/XfGIhiVFVNJ7so4Yy/wdYqfRDLDrYxU1YAOIDXo22s7usTB8AggWRvpW
	 liXZW2FU15wAFGkCiUya/5zvHCvX7ipyXLiTy+rqpmixcpX5zwlcYUBg9HYdJxfiFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLq6oFAk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5D0606A682
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 10:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C5D0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLq6oFAk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so34329825e9.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 02:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454395; x=1799059195; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=LLq6oFAkkMZ7/v1Vfn9roUdIkqRUHoH8fLppM4oY5ARQl4lgRiHwxm6WyzpIJSEPC/
         wSkiYI9Dlq8XLJ43/lk0W9IBFtu+EnnzzTwK27nm9CvzRCb2RkgXp34x9YbkCAtoXN3i
         hXBsxCMRXjdWVt7C7rurmSGFx9dFZ0RGYR0z7TuOMwiDyFK3z13XvPOKrLicyX5ndFoA
         ThHI9NAML2fvL+ZqE7QHFQ1paVNdxXs/Wp/IEr37PJ1TvkdcCvmxZmVx4VyR0dZ7CC9x
         +YWFMtQbNes/quu1KU/6iVX+pNOU/cjydcPXzTp/0cE0Rx0ZaLM/YlcVKX6zNvaQUxSG
         Dm9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454395; x=1799059195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrX/BLjYU7xWEHk5PtbbdbKVLQDOPu2PZrCMeBcxTDE=;
        b=h7OP8a8vutVgdzeai3i8qvzMyhLek8RTMWDrued4jYunImWOgNS2DnzKWE+WJfkODV
         vTh6EPigta8/wh1qZgzGYYjkIfFpGhSwksx6I0zOViC7AAfoTeqziTZYLi+0iirhl1jF
         MTnX+IpXsr4fVl2W2SA5R8jG5QakVrrAJIU2UcZG3/BJK7tgRRzyqDvdzk1578mb/4qD
         /j5L2SXkcTU3BHIdTHc/4XSnedf6V/rcm6bY1QNqjNsG34S7DKCasI0jkZ0rHT2Iqbpe
         U5GwGKWG3gOLvUU7NjbWD+b7t8ytcasME+et7vPtiktAFdKfKa0/+UJbmrJU3pP+T/Fg
         m7ng==
X-Forwarded-Encrypted: i=1; AL+hErHIxNUvm0J4R0L06Ip35B0LSRQMtgy6nYJgAa5ht+zu36IAX19EMeHmRRua6btzC/DaJDuQcclLLO37lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHpRROHZINb/SQw4gTLZYvVirpYu9ifEUyJkBhScw5rOy/Y/88P
	4FNL633rqB3oos1eOYkMcDraUdI4Zb0thuW4cxHpqQf7vQCNlDwD0cCR
X-Gm-Gg: AZFdTZcfjpK3I9/8GgbRax5/bnui5Wthe7zCavuvIK6wXF4lhYC/JLUDz2P7poCpDqm
	yrj0fa/LTdpL6bdvNO7zf0+dCB5IjmLoNgqJazsWgpHJddC5yxhTyfyeHuiosnX49pOntfNNiYt
	68nsL4TV/RAUkkiGfWvdccmsb3y8/JZp3Zhy30fcuzQ9f3pxm9J8BzoO1Bek8Epad8H5w6OYCbk
	MwW/mgWn1WwYqLDjzE9yMXmb8SP9RYE/vZWR/J1NO+lnaq8Sk7lqRipQr+VHQmd3TsoMzhhHkys
	2oUU/L9nN3C8cf4/jLHaZ8xCYIlARQcYrEdF4jyWScoTx+fJyWD6jCfJPOceGizw8PrBy8oLIV4
	1oDGPCiOaEW1axIZuG5b2/tOABlQzBKFjtFUQH3ZBUtWmvEDx9XekgraqwcahJfHgliLrPd0KNY
	7R8SSUnTJNi3d5BArJ40ObY0V/KgzJoLSomiaiZXNNwKrNUWuFLpSzTiq5dNTYGwWAm+byUVxgH
	UkOGD1lnZnw6OQe78M8jTU+UMRNkLW77lCjUJq2uUn6YNldk0VR5Z2Yx2mDLZnJl6liTLdS7Yaz
	ynhVmCYSgmKwQqBgpwLTbd8/jrOV7H/bTwosnCi2ZlD32/AxO5yS/w+22DWIml8AQHlzzn3mcFJ
	M04oGNcRVoQub/nk3WMp4y764copgBWa86Gyvi0raCoCWdO5RGnx/yGrFAWv8vSA5Mtf4x3tYCc
	Xe0xI=
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr269655335e9.3.1798454395510;
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
Received: from fast-linux-poke (2a02-1810-4e2e-a00-dcd6-2c06-bf3c-f73c.ip6.access.telenet.be. [2a02:1810:4e2e:a00:dcd6:2c06:bf3c:f73c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a5c3sm27675149f8f.3.2026.12.28.02.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:39:55 -0800 (PST)
From: Igor Klochko <igor.klochko@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	noodles@earth.li,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Igor Klochko <igor.klochko@gmail.com>
Subject: [PATCH] ARM: dts: sun5i: chip: Add the Bluetooth reset GPIO
Date: Mon, 28 Dec 2026 11:39:52 +0100
Message-ID: <20261228103952.951895-1-igor.klochko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

On the C.H.I.P., Bluetooth is missing after a warm reboot and only comes
back after a power cycle. hci_h5 registers, but the RTL8723BS never answers
and no hci device shows up. Nothing is logged.

The driver has no way to reset the chip. It opens the port at 115200 baud,
but the previous boot has switched the controller to another rate, which it
most likely keeps over the reboot.

According to the C.H.I.P. v1.0 schematic, the Bluetooth reset pin is wired
to PB4 (net BT-RST-N). Describe it as enable-gpios, which hci_h5 already
pulses before it talks to the controller.

Tested on a PocketCHIP (C.H.I.P. with a carrier board) running v7.4.
Without this change the controller did not answer after either of 2 warm
reboots. With it, it answered after all 16.

The cause was found, and this change and its description were written, with
the help of an AI coding assistant, using
the schematic, the driver source and boot logs from the device.

Fixes: efb09e4ea81a ("ARM: dts: sun5i: chip: Enable bluetooth")
Signed-off-by: Igor Klochko <igor.klochko@gmail.com>
---
In 1 of the 16 warm reboots with this change, the controller answered, but
the firmware upload then failed:

  Bluetooth: hci0: Invalid header checksum
  Bluetooth: hci0: command 0xfc20 tx timeout
  Bluetooth: hci0: RTL: download fw command failed (-110)

That looks like a separate problem and is not addressed here.

 arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
index 8c784a2c0..a03dea273 100644
--- a/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
+++ b/arch/arm/boot/dts/allwinner/sun5i-r8-chip.dts
@@ -258,6 +258,7 @@ &uart3 {
 
 	bluetooth {
 		compatible = "realtek,rtl8723bs-bt";
+		enable-gpios = <&pio 1 4 GPIO_ACTIVE_HIGH>; /* PB4 */
 		device-wake-gpios = <&axp_gpio 3 GPIO_ACTIVE_HIGH>;
 		host-wake-gpios = <&pio 1 3 GPIO_ACTIVE_HIGH>; /* PB3 */
 	};

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

