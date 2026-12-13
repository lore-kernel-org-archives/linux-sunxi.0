Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158206;
	b=ko84CKk4SOdmW+ZtBoffin+oWOZquPbagk/4maDnBuZY5UHKZ5OPnuu2a6+QCMdMOyWC
	 xrrVvWkvOeRimDbt7y1FH+B4/zd3egJSRbQpOldAIYT0It9oAkPzvGu8UdGfMpz/rGcX4
	 +5AXmCM62pQP43wylYeXoGqcyiO6nLEnuABzBQZYXqyf3DM3udWC2GW54rQz0inzEdbV/
	 CcMFgVPmCIGqpz+QrG6IQs8QQoHFt6489UXyORN4D9bLyEEWnFZ2tqXA70iPsdROpmn2A
	 FVpTmYPO26tOuehU+nltzKFgWjTk6/1TpPWYZEeFFjI4gkOSlhu2iC0XP+ecUlWhBOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
	b=MbgxeML6SULUOEsqOcWi9BgRpB/resbeGER4HBJfyB6bWUw+wvfdyc3PjaJiHiA6+7ty
	 mUmmpbkW1YDAzY03UjQvi9fXGaQmrUIi5DLH+M436IF6RE9nPbgNdgBKaLp/oC0fuF9dX
	 3If7K1ZnkCNyVqtHH7svMTnVe/PsUTxBAOs1P2FwnP3CTFv7ocFUEictuW5Sm8IVjSjis
	 +OVh39J3Vs/C0nDi7dmiq/QJnwrG6B2qIwrjggPjCxQQTXVVOWsPlO53cWxJEIYsDwixk
	 MIpHjvGLDvh492qRIN4o0yRvJJLj4kmpyxl6s9O8/PH3ENEkRzWpIoUlY9I7WbelM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCgHrdx;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5BA606A31D
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 10:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YfCgHrdx
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so3177429c88.0
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 02:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158205; x=1797763005; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
        b=YfCgHrdxIuwgyNEESF3UBodnyX/K66ZZ1TQA0U2wpXDgj8scLshLwqtG0VRLwsCVA4
         YcaTYrHpkHsdxn+L2s59V9AAtt933ShVODguzcr9yh1wm7ZeygZaPtMXXflPjzGX4NEH
         1NTe9PeKwfCGZ2JUgpZR2ZQQcvlbChb+oZf+buxKjZghYm91D2KoD/yNq+vH3Hoe+11J
         GSX005n1fJjsNFddxrm5wmJxNF2sfIMVKZG7pmtDs7ESb7TOGgTdW/Hswk17G+lSQFYB
         9mdQ8wxNM6Uh/bC0m4V/CziYZ9yiTF4dRZrrNUz0v/QrW9lrsUVFWjf/EHmn3MuAzOne
         MZ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158205; x=1797763005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
        b=RC+z6Mz7FfJlsAybpWqPGnh55Hon+ycs8UoMom/TBC68ySsyS/VsJPedGUFgOhxWqz
         Mus+OYBvcPKDePsfGzf8aNyZEfIPfiSCZ+qHK/lF5fxyxCoCHIMmF7pOZnJ7RjpmzoPV
         tI7OQObLu5LhOIvABm1/EBrPOTThzusMa/zmnOLjs4PR3eGPYwv/0fPmrwpB2+iMIpYY
         SgHy7B2dIcD+Y1BlhBHY28clmt9BMZ2emF0tLxFhMOfc59ETY34NF+r+QDvSxEsXpwbu
         z4sigILqfeVhIKGn5IjUjSKjcRDClnEhbe0bLU+54dor0nJUwEnV/qnnwAsW1VqwgtPO
         dijQ==
X-Forwarded-Encrypted: i=1; AL+hErGGk06q5NB3wvtYtdN5niCxo5wq7T06SN02lthhSYlhFmdOsWeld1DjoYwXOq4faDB5cNyDmUlRuoYFdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHimRlOw/F0JEOQgece9TjcXfegVlJWjqUit9wU3yPZBpgEfd4o
	g2NE8yqtsQXqbwMYoImmzXa1QIMJJxup7oUXrlYNGatfzLNqDRC9HlvH
X-Gm-Gg: AZFdTZcVXLFapPVA2iiqYotSt2ZDiQMngsbyXA4zBmuE+28Pde8XPJCAUMOTFsIaRio
	CfJ+KP1fsjorTuamcgEWik8IMLwePjOBvGyHph9FohNFZrICA7QSDogT4779nxUZS0K7LOGs0th
	A+jWF7OxnBgFsfJIKh6L7+tuvNssGlOZCxwvGHwfLCdepk/O2f5X9hTk2+fKlBQkQyJw69TbCgo
	UiC33NijpG+5/hRIfnlRb4u562R7NqmusrwnkqcsyrJxjDPUSkMwSGl5gPGt0YRPloefogPCQuU
	+j1DpkTZbxRVs163y+KUgjKWsnaZDnYhMdhT0JYTe20VKFe35gLx1b6f/OJ/5JAn40diAsotttU
	BOCD+CDDf9OVkaKmMTDPNXiys/KkQfe+9yhmsqIjhsDAR4LXfEwT3g9dTBOxtLc7/U6henIBTrx
	URtABujMpKu5Ad8yJbBDdpaX22xK1nJNYR+QRqAnFME0cwppQQS/m8hUiIA74+yLXTQArmnfEIF
	8nHWpPbR2FApnwabyR1ccRltnNXvYpZ8zBJBMsZxE2uAi8sABaP1UgxjdZxX+jV1t3HQsjJQh4P
	ajC/n0gK0F2rPJUeh+2hLXh9WmN7I7WBLvMgcKtCz4pacFm5gBTJMVhTkAhe2RpczxkU3EEWZAG
	+TCUtEg1Pn2rbchevsDojJ+g=
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr3353554eec.24.1797158205239;
        Sun, 13 Dec 2026 02:36:45 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm16249909eec.8.2026.12.13.02.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:36:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH] board: sunxi: Add TaiqiCat (TQC) A01 support
Date: Sun, 13 Dec 2026 18:36:37 +0800
Message-ID: <20261213103637.254730-1-jerrysteve1101@gmail.com>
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

The TaiqiCat A01 is an Allwinner H6 based board with LPDDR3 DRAM,
eMMC, an SD card slot, SDIO WiFi/BT (BCM43430A1), Ethernet via the
AC200 ePHY, HDMI, USB 2.0/3.0 ports, and an IR receiver. It is
powered by an AXP805 PMIC connected over R_I2C.

Add a defconfig selecting the required DRAM and driver options and
register it in the sunxi MAINTAINERS file. The devicetree is already
in dts/upstream, so no board code or devicetree changes are needed
in U-Boot.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

---

linux-sunxi.org is currently offline, so the W: link cannot be accessed.
---
 board/sunxi/MAINTAINERS        |  6 ++++++
 configs/taiqicat_a01_defconfig | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 configs/taiqicat_a01_defconfig

diff --git a/board/sunxi/MAINTAINERS b/board/sunxi/MAINTAINERS
index 344f52ea325..5f917edd9d0 100644
--- a/board/sunxi/MAINTAINERS
+++ b/board/sunxi/MAINTAINERS
@@ -582,6 +582,12 @@ S:	Maintained
 F:	configs/Sunchip_CX-A99_defconfig
 W:	https://linux-sunxi.org/Sunchip_CX-A99
 
+TAIQICAT A01 BOARD
+M:	Jun Yan <jerrysteve1101@gmail.com>
+S:	Maintained
+F:	configs/taiqicat_a01_defconfig
+W:	https://linux-sunxi.org/TQC_A01
+
 TANIX TX1 BOARD
 M:	Andre Przywara <andre.przywara@arm.com>
 S:	Maintained
diff --git a/configs/taiqicat_a01_defconfig b/configs/taiqicat_a01_defconfig
new file mode 100644
index 00000000000..1b60f935026
--- /dev/null
+++ b/configs/taiqicat_a01_defconfig
@@ -0,0 +1,19 @@
+CONFIG_ARM=y
+CONFIG_ARCH_SUNXI=y
+CONFIG_DEFAULT_DEVICE_TREE="allwinner/sun50i-h6-taiqicat-a01"
+CONFIG_SPL=y
+CONFIG_MACH_SUN50I_H6=y
+CONFIG_SUNXI_DRAM_H6_LPDDR3=y
+CONFIG_MMC_SUNXI_SLOT_EXTRA=2
+CONFIG_BLUETOOTH_DT_DEVICE_FIXUP="brcm,bcm43430a1-bt"
+CONFIG_SPL_SUNXI_LED_STATUS=y
+CONFIG_SPL_SUNXI_LED_STATUS_GPIO=356
+# CONFIG_SYS_MALLOC_CLEAR_ON_INIT is not set
+CONFIG_OF_UPSTREAM=y
+CONFIG_PHY_SUN50I_USB3=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_XHCI_DWC3=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_OHCI_HCD=y
+CONFIG_USB_DWC3=y
+# CONFIG_USB_DWC3_GADGET is not set
-- 
2.56.1

