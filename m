Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790280;
	b=WAt9K5exz6G1AQiu6PyD/fADZiD76a56OfSCo6ORpawjC8QQLOV6CKOxNYPAJAwdY0yn
	 Ym8Nzx6k4T5iXGqB0sTQQ7MPj+VOzuUPXVXIwSgVJocFLlmTkpBMHAHZlwSw2FI1jxjlI
	 UG1qQb4geiIFHGjVgfxqyaI9qPOIOw5DV1WldjmgU3ula3eJzDzAJgvOe7amnqvMMYGrU
	 X9VUH4+UP4xlxSIkAcWFrgRdOIUtn7pnOZkWwhpi2eRkKbHV190Am6zUEhHniwR5rlYP7
	 ULJZiG80KbsIbRRnR60ns8KqfmkAlpf6hq7UhxLL3PdoiMQJXPZ2GWa88x3AjYYPXZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
	b=COQDJ+463QY6JYqGEbjQOXSuI9Z4zLRrKzf1wIRhbW9P2I1wRmARyeU/cWO02lMc4jUz
	 IJfZMPeg01+8748MXqxRz8qkPGME8AdxBI7lnqTbvkT3qvOjlVSjLvR6mcDUHIAEi634L
	 Uxx8SXHTY+DWB81um25KqB/hHdU5ClX0KhU4SHlD3GudwVH6PPtOcd88dzFoNeHpMbB3L
	 ICqgBduD7CeW8d/9ZHom32AFGtujBrrnKAZMunnrBrrkYqpQBPJ4m8G9stYXdia/Mb9Mz
	 s6PAN9S3C1Z9C19aRoRuf35TcinJt2tm7KJROqLwTyyHyIfcbEHYt5qK1wsvqkcsAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgYJY1gZ;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128AA606A683
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 128AA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgYJY1gZ
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so6097577e87.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 23:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790278; x=1799395078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=pgYJY1gZaawsRni+zZe+HKEFYE2BjC1qBnYCxxHsY3a/sZXbMnJ470qh42/nC/jJXL
         HvcFaS2rBWFOEQaxIarglTQ9Eb3TOtB/9Yc2bce/osn4/HU1X5Zx6xCiNn7gwquJVgBX
         yjqCV4IC80v/BeduM9nOfySc8Q/jgdmPefRZZ5SJ/owt1iYby1g1XBAv0+SBGBXdv5sA
         FrXSUBQb/+uj+XURLET3fGlfbWQE4fPTphW8MPChkYPScENNsg24NtvNEta/2MSuoHZF
         whkl1smVl/f+X9T5ccCMQtLwI0O6uUJZ82cY6cDTnYxerCohjB/JTLZDaazfbWBFUkAH
         0+iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790278; x=1799395078;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nMGWLXhYXU4n4MVS8Fw4xC/eL4sOZ2rNhvQOYBaXlM=;
        b=xQrGWWeQRihTIVik3Rnw76gw6OVK8HHIEG3vBF09hYVqWJukmnauToHSZsfAAekek3
         GGG+8VOIbwn05tcpRnMmYMFcl+Yws6QKAUQZ6xe0E37cIpmezljQ53L4STPAKxU82K0F
         1AxwlrYZ2m1PEcNC62/LalcTkdV/R6+vlA/WHLfcn0350OphKyHhU11sDu0mBAPPi7SE
         lBouii7iNpQ0e1ixXKKRhviHnHYCMwrV/6f7/Q0ZAanTL/yi0dCKEtkP0D82nLbTCXqI
         SX5IWxvwk8Drqmb9zzm5vYrjdU5Z3kXvIVvBZMTj4ozk4J12624gmgC8oXAznH0EaTW/
         DeoQ==
X-Forwarded-Encrypted: i=1; AL+hErEXtOMXJgXcTgGMTJ3l/14+MzPMKWtsl7+gthCeV/guW4HqgY0IZKx2SKRIrSS+J3bUO/Yx6pXb2T93UA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXubLuDKlHd6gV77sSoDXTHWOjfVuoeLXGC7GN1H3C1WbAnIgP
	yBiVfPleR8QpAIanHaBN5A2nDb4TgKGGxen6crLEt6IXHeInluY/80Fe
X-Gm-Gg: AZFdTZfaCeWW29sfJGdlaQ/RkG6mAVL7aP54++4GKoRIq4FBDc70+JCbj+tlWmhQY6P
	UxqiGVCt34OmHAWxKLOdzg4VPBfGXsP3XjiAGC9korTmC8ijWZBwzdpDXM5U18MB4ILeDGdQNSk
	bfgTTqGN+wqoxMkAHvcpHvV8makNRDRdpLUsWZEjIldyyZZ2GteOKSWYZTM5g6z9Mwe8AlgO5tK
	7DaiHN8MPj99Ey13aB18Gz2MsyI24hgm/xEVcOipC3seNa39sYtEuRx6tACLRTsWFjlrWzFiSUR
	RjX9dQm+wfNiLz11HxgZAu4/sc5zoePbPygyiPE3Q7fNQM1QyAniWFeuFnrLaty/UdMUysV5OZ6
	clSMY2zeyjE8ZFmAGUPBGRwVfyhRSHLCC84FFhaFnClHsotnxFZXZrfyPKlro1wv1T+hClIbLwh
	KRQSFGWvzQWJ1LTE5VLkblMpcb9FDLJbPuPk1FKhxkBIKvj4NefzDRm4g480EI0DMyr3gIKHCyp
	jM4IQI+F2VktaXvxsNPXdmGVg9GFYHAHTP7C38tM/cv6joCW+KJF4z7JOcV+3el21gcHvslQgxk
	5CUDfiB3WHx4oDT+bca8SJD8E4z3A+JOnaNmzLq0Pfy/1d8zGlk=
X-Received: by 2002:a05:6512:3f0e:b0:5c0:c5e:3d7 with SMTP id 2adb3069b0e04-5c74e414151mr2622009e87.52.1798790278054;
        Thu, 31 Dec 2026 23:57:58 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:57 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] i2c: sun6i-p2wi: unregister clients before asserting reset
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.198-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On the A31 Hummingbird, the P2WI bus carries an AXP221 whose ADC child
writes PMIC registers during removal. p2wi_remove() currently asserts
controller reset before i2c_del_adapter() unregisters that child. Its
final transfer can then fail to complete, leaving the wait blocked.

Unregister the adapter and its clients before asserting reset.

AI helped review and draft the changes. QEMU/KUnit checked the order
with synthetic reset and bus responses, not A31 timing.

Fixes: 3e833490fae5 ("i2c: sunxi: add P2WI (Push/Pull 2 Wire Interface) controller support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 sunxi_defconfig object and A31 Hummingbird DTB;
QEMU/KUnit I2C-core teardown with synthetic reset/SMBus responses. No
A31 board test.

diff --git a/drivers/i2c/busses/i2c-sun6i-p2wi.c b/drivers/i2c/busses/i2c-sun6i-p2wi.c
index cf150dc77267..10f7a83cab48 100644
--- a/drivers/i2c/busses/i2c-sun6i-p2wi.c
+++ b/drivers/i2c/busses/i2c-sun6i-p2wi.c
@@ -296,8 +296,8 @@ static void p2wi_remove(struct platform_device *dev)
 {
 	struct p2wi *p2wi = platform_get_drvdata(dev);
 
-	reset_control_assert(p2wi->rstc);
 	i2c_del_adapter(&p2wi->adapter);
+	reset_control_assert(p2wi->rstc);
 }
 
 static struct platform_driver p2wi_driver = {

