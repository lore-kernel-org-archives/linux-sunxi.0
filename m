Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813964;
	b=JpmpcplksgrsNaL0TSuFvbEL+FAkFOQ0C/KawiSb6KrZAX5Ow2b09jwnDxxL91Cr+LfM
	 wbGdJSP+nOKEmnE8KrCpAe23kRyUK/n/n9IKWD8Hch+cH8LITCNledMyKfy2523UTIG4C
	 jtpkHIYI/ZTh9PX/PgmyooFQ/VuYpZV6UwVEvWvAa/BbITr1cbrzK5gB1ByihkduK1hEn
	 T3bsSe5olbOxBIOj7t/He3swi5/Z8vmP/0xwLUU6hMa/6PwKFZNbdnAjVwjGw2fDrUIjA
	 eHsheK5tAV2t8bKthOLZUFFeScNEWgxHK6UMqGIAPGk08oUCI2OWbmK1sd1IolsRQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
	b=eg8XQ9I6cChn0cLWdA/CdyiR1AlWEtBgS9IE0Cz0MhO4l0U0dIF2zKS63OevOXIt3Em6
	 TfkpWpEa1UsGP+nYvVTTfXAu1syhdcCsJtBE3Kyp00TZKmNMWMMRnEH/xF0GVO2WhI1Jb
	 4E0Hn2hhL8wLAVS6CTio5/JDUShptXutwcQM8YowXOHFxqWzLke2mwtKHNWeSmSO6eCYA
	 J8fL8t4ll3OiM8fstO3dkU5OtUdQ+DJqtgPx2rd/BFNZnjkRSuf6pSuLzQwAnuLNK91bS
	 PbuKwBZi8HQ6TJF2W0byZj6RYnaxpoxrlEb4rNyOQ+Dimk/UMHKi4LqGFq4Ti+nSAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTAW6WZZ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D92C606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D92C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jTAW6WZZ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2488474b3a.3
        for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 16:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813964; x=1798418764; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=jTAW6WZZlC25eFjFPO/aq7wX1aa9/hCufMFp/mfF2X1rEGwN2qd/2W7/2vgxxLBzQo
         5Pjuji70/J8NlU68eeat0ZDGoJD0wF64vPdCwuuMaJatbhuZCnIhkBFHbLznvQNRV/bN
         K5Dl15r6o0k62A3hl6/9USwu/5XxOZHXBQ3IPCsV7uZuYtM0v83TSCVx0VEQbH1wtP5T
         KMEhsVhY1Rcca7SdK+xtpeYrEMqmZQWidHeoyaIyHKo4ayja2yUx9p6rNVWDnCUFWMyG
         79Jw8MyGP39Ycay8ksbhWdQ27kiu+DSNG7IXyHCpMfIN2KCaqOiAKizgNKXevR6twqDd
         KsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813964; x=1798418764;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFx4TEQ1lfAHbAJqd23XjANFT7byCo1Khk3wVKjNedw=;
        b=Fp2kpRJMA0M1vk8rAwHz4Qk8EeJt1+jRxXoebqbNLfTynU35ZOtlqSDgIxmC0fDIm3
         g8FnieJFpROdlAeJUKtyU3wDqp0cKO4LBdVuS81jQ6+W3bVrCNE2qCDl518fr12vR5Zy
         Ks8/pzLDKNDnkFD37CcKQIhLp1/lz2H7xlmkjL7oxqabCnKTk4oylPWyZ/zvtWm3Xchs
         rLPcimarF1uGlaPphE009sWWPPeqwG+wfiWhHjqGwO/P1nnm8S88JQnkNyzLKs5h5uBg
         YgC4szBy6fClOm4AGX9MG5TLorRUru7b23c29LcWcxBGEovxjC4vHrk+Db5Rh0Tvj/io
         A9vg==
X-Forwarded-Encrypted: i=1; AL+hErGJWJvqtP7BGX2qy9JPnXAnCLOkgqqP5J+jIRN6p7wS+YWWXHmuNiBSCrjTvZQHhrHrZvRL7W3X+XFc2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDMn9Hpw4X2NMK798cZWCRRiWECiahezu0v0/Q+5KhIPEEi5r/
	IN+iW1Ci/53BdcbLfZtGmIesojslQUPMRjo6ExKgjxMSTmZCvXgzZbsX
X-Gm-Gg: AZFdTZePi1/0zV30WxAwph/C60nRByGDap4CTsmLm+w1+Pz+JM+1G9Pyu9zKGwT0pRt
	4nXLB0GTiylF2z+lShLts/aMa5ro55XGrB5N+1d1D+IKrj5K+j4Voqw9TLfauR+7QdEhCS5/N+N
	M77trkeYl9e7C9CnWtf54fXe2uAa+rpIW05zquKLPBulvVZl5f+7XxhSftPz42GJA4v3M55SPys
	1oEFwYgJVTzedFJhzQ4NmBp8g/3WWJ3PQ16A0Nzp9VH0NC/Brb62uaQoQGXb/tEdS6/G5e+3usC
	jLSzM4yW4LaTgpFzl7SZA0JYbft+2r84dJ67eprpgyOmLaCPr+yJ0xLKZwMGGhVisuwr/20/s0o
	z6p6BWVlrY/L7nVeM6yaJjEc3Snweo02BVZcs+XEkBGQIZot2R+bsJKBiLq8nbwGot5EWRDHsfY
	S7sMNl6tlNNZoGvO3dXguAZAtG0MJZFuFxsArAM61X/rSCmxiJoIOdqhZCtRESMsBNpWAGC/0I3
	yNOcge8wesv+7kEzUVO/3vT4GP35/F/on9IqMhKLGw7TyKJsqUGsV8KOY7AyC0L/8BpsQcKNSBe
	S5jXCp/CGSuH69p1eUxiH5g2XFQbyqu6R+qb8/+eGA==
X-Received: by 2002:a05:6a00:1701:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f246de0a20mr3956632b3a.51.1797813963761;
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:03 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for WalnutPi
Date: Mon, 21 Dec 2026 08:45:31 +0800
Message-ID: <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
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

WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
Technology Co., Ltd. Another English name is Shenzhen Zero One
Electronic Technology Co., Ltd. Add its vendor prefix so that board
compatible strings can use it.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..f1d53eaf9f 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1887,6 +1887,8 @@ patternProperties:
     description: VXT Ltd
   "^wacom,.*":
     description: Wacom
+  "^walnutpi,.*":
+    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
   "^wanchanglong,.*":
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
-- 
2.56.1

