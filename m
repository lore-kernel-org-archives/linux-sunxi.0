Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178227;
	b=1cdvVVOuG35fDl+mCb6vBAdhL8s+h7CuysOrnr29MC3JnSL8GQ2L+IbhmzpI9vqJXTPV
	 LhUdhEkD/wfgRZheQbeODtTniLNxu6EaUbZzFJeQ/GVbnZ4HQaWElAZ0tSXUv/q+culS8
	 e8WpKbn43lB8FmAg74Snnds+uIUtw2EcSXIslRJdHppgb9gAV4mIHiJqtWZ1y/JpaealC
	 mnnyEWPRFO0ffQXKeUKqpRzg3Jiu2Igyz02AnlW5IXWncn8EpcHJoIE79f/DR6QoDEajV
	 Y0EGGUb1bweHVFKjccXee/BMUexvlMqucfwlowCr4ZJ+VJLMxY74UHxSeyP0E/KzFSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178227;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
	b=0vkJ5srsJ/Th0Xx/aZAfoZleCTLoFHD/0ikjiAV//AjTCDoCwdRk/v/R0rHqWSbfb6je
	 4R1PTTdyRbgbAJ9ANcFUnSLuaNkKmqkH+G5JQE5drHon3y1bZMh+CDzUlcXcI400uC+We
	 wQYWfcwM2gd7rawYwVeLaLKWTtM6Hu6UkQY6BQ5ypjI0DX3DcGF05a/DzSGOQ6VJ9XRwV
	 iWTl26ihKukw/3iPtdHtdpm7ATWUsHcz15X3zzozSnqG8X/aw8zfHUFrtvhmJ0hcvZ47F
	 NNerqO1+RuO5nVQzTDbih6Mmj6PDIPep0iBcmjmKNlO8fF2YhJoJdVR0sN9at+Wn+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=floating-gate.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77040606A322
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 05:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77040606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=floating-gate.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1385242b3a.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 21:57:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178227; x=1798783027;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YuV4T/S3ymqyisSXL7/GUMd9DPx0O2/8OTjV7s6UKc=;
        b=eoqToUUBzYlwX0fzqul+3BEMkzpj+MGBQ7FKbrFeyE+llyEV+29ajCHkOcJJ9N50AL
         F4WGunP6nn1xOGnfHZwdGUCNXgOz4WdQkmoZK6d+EQwEla9B0xANZynu1mXMvlCMplXj
         4R9gJFyW0HaGoOg+BFkreRbagjFOeK03jrL9INRxv+/3XRKiUAfXPqzjHmaV6yJgcQv4
         Dzv9fdJjlI9Hk0hNualnlvvPNbsahaPZl06FjX6Nfs8aL4Kqcq+ZjloeebuklGSa5gN2
         0pfjWgec4TjaNNQKmasDrJddLL96v9NSXfiY8EbnEs71r8sQkZrMNQGocJSYwsSPW8io
         psNw==
X-Forwarded-Encrypted: i=1; AL+hErFzc4brhST74UAffThX0HwyM+AmOSwjs0XbcZH/ROWRPksODnvEfp0uOkbpIjy+dIQiUFQcNTsdbLdOKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ75nv4fp2OOJ+Lv07vrGsM9adoQZSxQEu8D4uvtTg6E+7datS
	TcNJIwZPBz33QY1aq8QDFbjlCYmo1JTqzeS/Cybl6SvkhTz5Y4JbuoTVXkJjP5NF
X-Gm-Gg: AZFdTZcp0ae6wLkD1fxt0+yWgtYCdMykE3+GR+YlvMk9DSlDlfozJyMv4+YlHAGiQkW
	xKKdkKyI073P4uq2WVj1XSh0vojgqOtnx4imXFZkMDx770ndUs5irUBHq3LGNHbvmIEUuSX/jbo
	OyEe3iE0fiCbMR4jCSbREyRukvSDQpnTe2GpMYjhknimH+arE4ZCRpcE8ZJhGjyTChlTdIvispj
	pLzMSaagqVyIMgp1iubTrwyP3MmXC3SMOssh5y6iMydmRM0jwPrAaMP5TE3d22CF7cslDI+VGAq
	NtrNGSn/shTADzwWAdGM323J3YjkFGARUuWq6FprogEAoN8k8/94Kj1tmqr7WmgzspR1ynjZg5V
	z6CzgQdIIQtJFhJZFr6vVHbFNx9Z1bmT8b7GY8LARYVKS9xNlPUiNK1AvsCz4Nz/v7ukD7boXSP
	d4oRM+Y6TTNYMuoih5LuxeiCz3MrNEYKIabP6NLoTvwnjyglKYO4PkAYV/0Ynzn64dFWfOE9Bnn
	pTF2pZvAIWvN94ep+hCAiaRhV1EB/FpicbWsdeWNn8tg3PVT985TvtjISmgCyAisoXbZQtC/iWj
	K3/AIrWXM4gsqP991xo2IZ4tXIUiP1SEdlnuSXYOOfF9rTPabi6JCoAYTzG0FRup6bi+WrQD/1y
	ZIyKTy3pnvROlKL0+gqsXNL6znmg8D+LkaEJc
X-Received: by 2002:a05:6a00:847:b0:8e9:301c:89d1 with SMTP id d2e1a72fcca58-8f274bc8ac7mr9310594b3a.1.1798178226813;
        Thu, 24 Dec 2026 21:57:06 -0800 (PST)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com. [74.125.82.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm14112410b3a.54.2026.12.24.21.57.05
        for <linux-sunxi@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 21:57:05 -0800 (PST)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4709362c88.1
        for <linux-sunxi@lists.linux.dev>; Thu, 24 Dec 2026 21:57:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEWDRn3asIe3y9Xl3XYUW5SzYvddGys8jFjEzxhfoaaB6ij/z0rKBK5a9UL3IPr7do6Wi1vC0ODpKWSWQ==@lists.linux.dev
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1ed4:a15 with SMTP id
 a92af1059eb24-1c9b731b864mr10088257c88.15.1798178224800; Thu, 24 Dec 2026
 21:57:04 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5LuK5LqV5a+b5aSn?= <kimai@floating-gate.com>
Date: Fri, 25 Dec 2026 14:56:53 +0900
X-Gmail-Original-Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
X-Gm-Features: Aa3M54ovFNezdjqZcK4jfK-BDWplrc1s6KOSrLtgrZtjr5fnqEVUDjt1GhPrICU
Message-ID: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
Subject: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, regressions@lists.linux.dev, 
	linux-sunxi@lists.linux.dev, linux-gpio@vger.kernel.org, pmazzini@gmail.com, 
	linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I have confirmed a regression in Linux 7.3.11 on the Radxa Cubie A5E
(Allwinner A527).

Test results using the same board and USB root filesystem:

  * Vanilla Linux 7.3.10: boots successfully, SSH accessible.

  * Vanilla Linux 7.3.11: fails to boot successfully.

  * Linux 7.3.11 with e7876aaca263 reverted: boots successfully, SSH accessible.

All three builds used the official kernel.org source tarballs and
equivalent kernel configurations. No additional kernel source patches
or out-of-tree modules were used, except for the revert in the third
test.

With vanilla 7.3.11, the LED heartbeat was observed on the first
attempt but not on the second. The USB root partition remained
byte-for-byte identical to the original image after both attempts,
with no persistent boot logs. As UART is unavailable on my board, I
could not determine the exact failure stage.

The culprit is:

e7876aaca263bc59982821b2c60f5239976888e5
("arm64: dts: allwinner: a523: drop the PA GPIO interrupt")

This commit depends on the following upstream driver fix, which
appears to be missing from 7.3.y:

c91d61f68440579b3cf7d802e939217c336ac938
("pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs")

Removing the PA interrupt entry without the corresponding pinctrl
driver changes leaves the IRQ bank numbering inconsistent.

This backport dependency was also raised during the original patch review:
https://patchwork.armbian.eu/project/patchwork/patch/20261210152926.355111-4-pmazzini@gmail.com/

Detailed test results, kernel configurations, build audits, and boot
logs are available here:
https://github.com/canta-9142/cubie-a5e_7-3-11_regression-test/blob/main/RESULTS.md

Reproducible NixOS test configurations are available in the same repository.

Could e7876aaca263 be reverted in 7.3.y until the corresponding
pinctrl fix can be backported?

#regzbot introduced: e7876aaca263bc59982821b2c60f5239976888e5

Thanks,
Kanta Imai
