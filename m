Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158496;
	b=WgwTqv3Xc5Pa1W1uCuOfnfDogA8Fazts0Ee9F74/5D7ZF0rhljia8n7ORMQd+01ecY0w
	 TuSKtZZ9oNfP5M6OwZeh2uzXSKYri8zjcpVEE1VeD9e3h/Imec9hmA9Rrn1k4/brp/1b7
	 1PWyhYj1uq40AGzn0ofDr3eB+Yi85CuCg3b1Qw96ezpcTphSPSP1Cbdtu1+YnuY9nPQa1
	 PnE/877HTPYKVSiHO8liVVQhSSw/OobnP9ddzGHPeEhP+hLyrEmKWczDLVOfjsQ0Dc+cd
	 TGA0gS+LsWf/RRxRdro1qkQLQ9at+UAdzkQ5FmgKYdbzceyzlWX7XFp7lO110/XwM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
	b=o2vwOf0v8PasOvQGl0XMzt8fg16k0Aq2+tmlpBOYajNCNGjpflaWm851ZQmhReUCdKfp
	 dsURtLaZ5GrTpGqV3kyOmdv11SmYiaST8sfHpVAGDckKD6ggqS7h9ntJY8b5vNVyXlL6z
	 KUfiQ7pGb9u4VI09QkI0zI0Abwns5MSgUDRFXgacnV7f0+YCpJJ29LvK9LkxTRK5RvTug
	 WYe3+2BvkMVL+2aX9j3DcwRalQcFx0V1Ra7s+9XoLw0qiwtCrrMA+IzJkY3ZqhCxjVXW9
	 7DtToqxE0sRTcvCZAdFvbIO4glZXHKMmbN8mfP7OzXfj+A1rc8+wPM7zos54ASL5D1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gf8A/13v";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B76606A32C
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 10:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gf8A/13v
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4326241c88.1
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158495; x=1797763295; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
        b=gf8A/13vR9cAcDXMOtlxQ70jwPZ5/tf+J4Pvk1PO3pBLj4ScXgOZgHdGkI/2Nz6Frq
         Jp5aWBOKz42PVq26E9HkCl6A6ggTa25QO0tYodWkQOCQ61mMVJ97ghvK080wPuT98uIb
         eUbrkimNzjNeipvmn9UJEpIyhbzgZRKW+o4Ro5zB2i+NPEHejA8bJuFqlyy1Aro0U513
         c+T/jKlGVjOvcbfCnEoMnSK3XdOCbjx1jTKJ/vQEU/QoH1EwH+JV6yG8Ek2YOC35GN22
         4o1oxFwN3KnIk8PPohx3LRFdjL0UsEFIVDIFXcMhHAIbkMEP+XIrlvwf7iRmZERwboh4
         cHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158495; x=1797763295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
        b=2dZbwX5MO0QVq8UF8UO/Mgoti3YYF4Mg6lSCVUPwub/bE5O6vg1ME1k6rEo0z7EQ7R
         bzZyu4sT5cSpsi3nzXgkA3xHcfTEOT4zxaz2CHpgrlWdk7V3ForBsn9Zd1o3GDKGHI2l
         QKivzoFw8bLrNG8qN7YTKka86g5eQeWJJvWyr+9WRbq1uuo9joqwGEXCmQhBVuazWPtY
         QCNE3kjBorFZz/xSut8s2jOXziTdVbHGHyg3xrdli59hsbuiTGvO4lGx1wsOkX3IkcRP
         hxnNTG3Zybx2bV4BgmEsuLH0q4aIKeMYYWkd1Jb0z2iZ8NAbQxT2qwBzhcQZDwZAphc6
         ZDJA==
X-Forwarded-Encrypted: i=1; AL+hErG5HzCSkyanlzQbQRSGAlNkMCI/+BWbjU0cF6nWdNL2G0qrM23WRr8xJlUCCG0k835G0S85EmBkyQfRDw==@lists.linux.dev
X-Gm-Message-State: APuU4Z83FOToGnAtFvindRYmYanqyTgbTTWDNWDC06OnJefKcobqF2S0
	B88yl8eXXnY9s0fGuT/GJ/APFThun2gJdLY1MRdwQkuXe0PZpFPjgSqO952dkDqgfQbbcQ==
X-Gm-Gg: AZFdTZfK8zOJGBz1E+yfw9inQcXpEm/a6CuvdvxRgisaYnnKSerpTBVEfvYitHVKmGp
	9JhcNOUfn0sVkkvTHLoE6GyvJhSDC9a/fKfEMjMdhjaWgywLGiw6ksQnr9uDa/DqZPZRgX5F4HE
	epiJRvieXBNgWRQk1QX7ohm4/sdq++9xxJMBN2vP2jWXtpgsuPWguT6MdeZvKprVfDKNLlECFdR
	sI9pwsZ9ZK+/L6jGyVJSpmkR7ENnxfMrfUtvkztK0mG8Drje/X9lyG81cPJqi7G8og/5I2leTon
	wRWh6kLnQBUufJr/vElPvKUcKEp/SOAr3HXpsvF05A45ay1I0B5lDRgk8rUD+am6jnHw7t+8chn
	rXrop1dDm+PDpbJpLma9Jh/AJB7UwVPkDjdwwopV6l+eUMLNWhkfLKU9nHKZasjn1z2Bf5sThlx
	G6kTcD4CLY3EqN1DHMdJTZ8bGUZ6Y8ING7KTz53qovNg33xHOdlfAUnZIL1jL7bIF6lrhZm2IB9
	LsaaElslmAGupJT96WHvAbY/QHsHiaq74dZ+EB2Kehg9CmDzhWo/pCezEJIjh961q1rS7Bt02ZD
	1oOCtULfMvFAUOA2AEyEq5Y55VbVv5SZv96SReN4qhS/x5WpxfSZyQFWwIL8Nb3jbr769/Ct4qC
	Khw==
X-Received: by 2002:a05:701b:2715:b0:1b6:2db5:783d with SMTP id a92af1059eb24-1b62db58144mr1250512c88.37.1797158495302;
        Sun, 13 Dec 2026 02:41:35 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm14360066c88.9.2026.12.13.02.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:41:34 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,
	Hans de Goede <hdegoede@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH] board: sunxi: Add TaiqiCat (TQC) A01 support
Date: Sun, 13 Dec 2026 18:41:28 +0800
Message-ID: <20261213104128.255089-1-jerrysteve1101@gmail.com>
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

