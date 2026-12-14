Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286301;
	b=KYpDA5F3axyVszwDYqqlty1bVl7Up64xz5v1cfF9ZjcZOe/boOTFpMoIV/ra/hkfyzq4
	 eOXBITHjTlogZbit39GBhHLHQu+DHLi8bqIZO6IT6kGXnW0/9lM0zTod+w227AQChxWyW
	 NPP0Gq6MHVRUFn1nFFE2D3QnM22STIO96AQW9KxJRDhO6yPH9LZ7HwUpfzw6L/gXQSC1b
	 VAmzSLfGbUxoNz4d0pSe91glYbzWcwqGfErV8qipxc1kuzqURP0qAFidaX9e2nplRku8+
	 R4xs/ptwVEnjxq2P1Jlv2Ts58sG3i6HlpHEs6m9oMAsPu86Xh69WaHSUuIpOzWfC9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
	b=3dfccFYaiwWFsjbREE2lHe8Ie/OVal0/KaUKtZ6oGnYPxwV3GAtLVmBssPOeM4Iz1Xg6
	 WWpjePXjSTQhESTV8NvLGvGE5zUZkwb6J9gLgF6scPAwEvvDC6NfafY8/PpbjEPOHxL+N
	 /3/1ynhmNpVp39VIiA9tNmg6WSD7kelvuV5OnTz4nrBeVVoj4gA9BJZFFprZ4JiRQcSgT
	 A7UX+bEsvZCCaZr7aON3mCshQ0xu1Xcqmajjkwg2NgGjmh39CrVq9Bi5hqOTMR469U3Y4
	 1nRSpZYQIEwfc/OpCYP4VwMnFIJpPHXKvZ7pE50zFg793u3DNVE/aMsqrPUUkSRMU3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZTULi/5H";
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC51606A31D
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 22:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZTULi/5H
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so204869c88.1
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 14:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797286300; x=1797891100; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=ZTULi/5HZymAddvjyu9EtqvnKW1LFqrdTuDcOqxXOwpjUjPCFN4mQo0c4BFOsA5HWN
         kDNj8eakBxrwoWwppRbQsjyD47mCnmufRt8ld9dQLrlXARBaZLzrHb8bDS5Vyry6NjvZ
         QWfUw662izl8OT8Dr1zsE++/rL08fDqdP5Bghj2GcYKv2uhe0MJQkgcQAZb5v4lSzoJE
         zRjRtZq885x+8YZaS3gts6BqmzgmgO29nkHrVl6Vm/3du2iVAjEna3TjyNqorPRxfUN0
         J0myByFRextnTuLyqfACqK4g8yemGquKsEqTgxWk4+D+dQW/aLbdVP8g6CdZXMeZ/64h
         TC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286300; x=1797891100;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3T9XtXDQF+A3eEAdiOA/XdAPc1at8YpmtysFvdZvE8=;
        b=GskrwrZbBbL6rI3357jfVf1a4TVmXgEaixUtpxu7nhvg+bWdJ8UUsmOEzDem4wtuVX
         +oulqis+uPXlitht/KwRRLvjruvUqK9wtKbadgQCzVBEHybmYw+zpNk8deAgkh6ww6YZ
         ZBOuL55tqLzP5aR29zNGSn/qvlcyf1BUh3BnW2jmrVJb6Eng6vqnL/QhAmN8SRm0oROd
         Y0eVztkfykmDC6MStd5i+PePpJmAaf5dKtIp03IH4ZwcKHajErr1Bdox8AYo19d8SQtB
         Ae0vqAoR6gIuaA9fw43UYmAimKKrOwN35wHqZRbrIisMCDDrjmOb9ceFykfQk8TtRwV+
         j9mg==
X-Forwarded-Encrypted: i=1; AL+hErFiT0+dZugMaFcJlITSO7lixRFYaWZMVmH7jSDIrz2pTokp/4NNpyS+iIRnffi1SVl2Os/ZA5kzKvpCQQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8AMAYlcJrc8zbHb0ljG9SMsGRhzm1r0WUUVY46Rk+OzL3U774v
	kYo+0+Lrsuucti1Hq1eRrrQzCpG0KmIGA02GC/SI3wwvjjag0UWKMUsx
X-Gm-Gg: AZFdTZezRfw2UHf5rkyhD7N14e8orIl1H6leMr2q6KIHCZbvdPHE16m9KiAGa8qJRtS
	SPRdkAUF9PfydElYvKP5B940TwX3fEmkKQUscEpuj4trxaPobpOWZ9Cwk17SUEYPrR7x4Ba+P0J
	wDgA6m4UdLLgA+Ld9L4VPzdMaLEMzcQVH9u/yMapMBIdqPyq9aVgKdqBOoVfaY2VZG8rQyOB7VR
	S8CPah3JwX1kRN9hdlZFu+Kd6/wRyuLP6olGcyWvPKIuxGQkPw9FX5U4qNGTCpEVYX7tavTRDqq
	7etzzHJOFX9xjHuz6hf2VZFols+ziNgQqY5BV+NiWMPItvp1JrI02L8H1vcbeAgs5U1Q44Yzkwr
	sMnRtDsrvsUHFbdP6CvTTTk35vWk/lv12rVg9k3Bo804QkFeAVJu7HVJoFrrlsslgMTa5PoLbfN
	cAWCMOpFXxZ3ie7cKAKXa4KETIsaLhX2xwD2TBp/oHgh/pfAVpYtCmyNtZS1sQFYMVVhwNDUlWi
	tTIAutT0i9NYMYiSXAtScPMdbTXvKT38N8luYLG8i3amkM5CB+lUPkxvSv3JSMwTX1Qerx0g11W
	5X1RbvYADTo/1XH725nVIb88sHXNiRM/BmAeSCxwYur4KVwQpb1hFcvz3vAMUqppgrHmvhtyWHP
	/6DVbuJscuyo1WSo8eA7Dyg==
X-Received: by 2002:a05:701b:465f:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b62529ee36mr5553551c88.19.1797286299802;
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm27162302c88.2.2026.12.14.14.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:11:39 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: allwinner: sun60i-a733: Add watchdog node
Date: Mon, 14 Dec 2026 19:11:38 -0300
Message-ID: <20261214221138.17409-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the watchdog at 0x02050000. The address and interrupt (SPI 106) come
from the vendor BSP device tree. The vendor driver programs this block
with the same register layout as the A523 watchdog (control 0x0c, config
0x10, mode 0x14, key 0x16aa), so the A523 compatible is the fallback.

Tested on a Radxa Cubie A7A: systemd's runtime watchdog drives it, the
board keeps running while the watchdog is pinged with a 10 s timeout,
and it resets 9-10 s after the pings stop.

Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
Assisted-by: Claude:claude-opus-5-5 [Claude Code]
---
The compatible was added to the binding by Nguyen Minh Tien's patch,
applied by Guenter Roeck for the watchdog tree:
https://lore.kernel.org/r/20261129162118.4157045-1-tien.nguyenminh@embeddedlinux.blog
Without it, dtbs_check reports the compatible as undocumented; with it
applied locally, dtbs_check shows no warning for this node.

The same node (address, interrupt, clocks) is in the A733 dtsi of
Alastair's U-Boot series, so Cc'ing him in case he planned to post it.

Tested on v7.4-rc6 + sunxi/for-next (c9700803), with the A733 series
this board needs. Patch based on sunxi/dt-for-7.5.

 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e22223797..1bb30bd6d 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -214,6 +214,15 @@ ccu: clock-controller@2002000 {
 			#reset-cells = <1>;
 		};
 
+		wdt: watchdog@2050000 {
+			compatible = "allwinner,sun60i-a733-wdt",
+				     "allwinner,sun55i-a523-wdt";
+			reg = <0x02050000 0x20>;
+			interrupts = <GIC_SPI 106 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&hosc>, <&rtc CLK_OSC32K>;
+			clock-names = "hosc", "losc";
+		};
+
 		uart0: serial@2500000 {
 			compatible = "allwinner,sun60i-a733-uart",
 				     "snps,dw-apb-uart";

base-commit: 2f8e02bf2c902f1cd995dbd770c6c13ee8e65349
-- 
2.54.1

