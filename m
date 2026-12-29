Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537653;
	b=O3wa/rylnttNk6FxdXbfTUTh6USOyRXhxopA5tMoyaQ0JYb9ovf3mgTDkdcNEjBRTV2D
	 he/CSENUH3wFbx9iuRXbXDo7UOjmG3b6Yhfhkn4ppN66lWbSXGiMyPSuaeR5UOBxkkY15
	 8WEjFf0W9si7fcIvxCqU4afK1EgB9Wm5tGX+6NF60IjK4cjlYMLOrOQLTNdTxFNAaSL/3
	 PGamOGyhhNGPwtx/GxXqMg+352cCCq+/kqIxrTJ3zh8br7BicXc9y/YF+s77p+xxXEYnG
	 6LGqWrNvmAIPyfBRayA5PjtBfmZjMflE4UTA6WcJmRPvmgaH/BMdbWBXwK4K9I4W+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
	b=07+k60C7q209kN3WWMSWEbnz+3Bn2OSDPpIh47u4wjP1ctdq8CT3Su4loX1GsRknF44G
	 qA1WeUAQEgD4J6nFZj4cY0KSc8K/YGGOv0OY8EdmiOTMLrhJp24fci4A0Y8lrStw/arrM
	 +z+ZnzRsxS9Qt1iK4CStiSCc7QAQcwVIanb63xIoRa5mLK2UOjQXUE0BV03vvhptbhCKZ
	 iQZ2sQMH3ZXy6H+i3Xds8s3Mq6JRdKXFE29FCc5DOj972TJbsfftnhO73PvByFoagU5Ew
	 g8eVtChoNN8wKwmN7hC8BNCE5wmDBtCNReVOtP3cvLoYUyIbY4KxAd3odrF6Y3jt6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KscVF48N;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0855C606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 09:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0855C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KscVF48N
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f091697ed6so1064334f8f.1
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 01:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537651; x=1799142451; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
        b=KscVF48NUiliHsxrsnHMlsgAclZ7x6uxrbWQ8k3XbSLOT5PGCHTLVZQ2vxjyAwA4oa
         QF1fAT0xHloGK6rkE3p0O9OoXltbtrVaNIkG/qNqsMNRp91G84fRMThHtNWUOmNlBe3X
         HQCr8CJvqDds/XBD6WzTf7BVMATjJ2YGpR8K3zGP58mHh9xmv1EG9q5CIyk0hq/ySNn+
         K/bzjOiF69tW79woUgc2XXo4nLUvGeq8vWD8gK6kqN3C0tEmwbpdwNARWMuK4mcpSqf5
         50PxGrEC/6zDazSvOLMUspGCXkwpmyxdSi25rNSVbdqKey+byborFEmc10quHXu9CJkm
         vG0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537651; x=1799142451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtbwsdTFwbodVsimgV1I53biVMbLao3u+QwwtagckfM=;
        b=Rj7PaGv1Xcr1v8zq6NaiXDPsoQXVMQgsKFGGveIu7kiZ6jGs/dqma6kWhWRDQvbhWI
         H1lH7sIMv0f4o1Vl6XR+mJxDPwRNfHpyIUiue0BHU6g8lUuMfLOUm4pMidMaPqHLn7Ag
         j/FxmlI4GtYBEWvBeaU5YjBE6reTGI/RS2CaQwGE3S/SKWsjlbvONHlkLiShrVG5Z/yN
         GehlWBovHRPsXMAKTRUFCyfASF/ZQ16U97A14j1K3//5eJqirvbEhQAu8kwBizyUamYW
         /Uk3MKbdkZkz2sc7RuLwI9D0+reUWmGnO00qaAYgGVauhbhgclfk+xHViU/D2ay3sgI4
         512g==
X-Forwarded-Encrypted: i=1; AL+hErFphWl9n/eJyJw6G0apIRHfqQ8bq3v2bLMlF7x8u8oZz4pv1kKJaV+EhDze/WMktAfVWxUFqn2M50jHQw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHN//C5WbzndT7TWePjFtnqVDlFsM7+k4Wm4sfSKXB9HKNF6qRn
	f/LgJaH1Adpzw9ZHu6flPARUkdisO8Ippq3gFWcWB2B8VGq/RjKID6BX
X-Gm-Gg: AZFdTZf44LbA+e6RLod7xuYpQezv2WahB7Cb8QQVxZ10eGioehKgvwNTTSqMZekl5ec
	W179Pm6VzC+YvPqc7WjuFF6+hWNBdQo3tdo23NnAKrJOb3QUMmB7GL3qHORb3v8wexvz8oL6f7l
	w4usYZ4sUh9f54q/7tT0eN8kcsR42616wFQjjQwyiER16A8Yf2crat09yDFIPPvcd/Xu4nBkEft
	gNjKHgTc9J30aJVrzDWaoJn9vVdJ/WmJsJz8JOf5sbeQPkIdvv+1TA7sgC5vViONZvkHlUQZebw
	lx/DWGahk4LIZFaYbqfzvQTUTbQmOVpVftejjjo7Mf2owC9/nMfgMk5qiXLIf4T3mUw5lB388+J
	MF1LG6e0DRzHTS3kaNAS2GWPkw0KD9qxabzGeas5CP3ZynKPpTuYhgVUZEjgRz19jD3TM/PmqaN
	zfaUFC9JO0l9MZhYFFMdfXhfRNzx/fuvxBPPWAK2mIcMPs7NNdCRLJMSZ3gpn26Rz3IZV1TRwja
	ABWFGtDdJGLsgMdMvjMlovQ8lrCT5HNiaiqQB7BBkq7VZwqz2RksT5OqVjzbNdg0KqW5sQ9f6AO
	qbLyFry+DVMkwmmIp6x4dZDJYPVs8q4PCilEPp6sb1IDva3PUTL5e/R9+Mt96UjqGLna8g863dV
	o2S1sv1gHX1ol6ScKyq3+s8S0bnckGsk3Tm7bnmEW3vjDpE5WkPpEkQ==
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25dc with SMTP id ffacd0b85a97d-4f1492d2726mr33070527f8f.56.1798537651190;
        Tue, 29 Dec 2026 01:47:31 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm43221391f8f.51.2026.12.29.01.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:47:30 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: trini@konsulko.com,
	andre.przywara@arm.com,
	daniel@makrotopia.org,
	peng.fan@nxp.com,
	neil.armstrong@linaro.org,
	dlan@gentoo.org,
	dlan@kernel.org,
	enzo.adriano.code@gmail.com,
	junhui.liu@pigmoral.tech,
	hdegoede@redhat.com,
	ilias.apalodimas@linaro.org,
	jh80.chung@samsung.com,
	lukma@nabladev.com,
	tanmay.kathpalia@altera.com,
	linux-sunxi@lists.linux.dev,
	u-boot@lists.u-boot-project.org
Subject: Re: [PATCH 26/26] sunxi: Add Xunlong Orange Pi 4 Pro board support
Date: Tue, 29 Dec 2026 11:47:28 +0200
Message-ID: <20261229094728.1023531-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113023236.569054-27-alastair@d-silva.org>
References: <20261113023236.569054-27-alastair@d-silva.org>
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

Hi Alastair,

Heads up before anyone else runs this: DLDO1 gets set to 3.3 V, but on
the Orange Pi 4 Pro it's the 1.8 V eFuse supply.

- schematic v1.3.2, power page: DLDO1, 1.8 V, goes to VCC-EFUSE
- vendor DT: sid-supply is dldo1, with voltage = 1800
- my board reads 0x0d (1.8 V) in register 0x34, and boot0 doesn't
  write it
- your Linux board file (v4) already has it as vcc-efuse at 1.8 V

With your SPL run in an emulator, loaded with my board's PMIC values, it
writes 0x34 = 0x1c, which is 3.3 V. I haven't booted the series on the
board itself.

It's both CONFIG_AXP_DLDO1_VOLT=3300 and the dldo1 node ("vcc-sd") in
the U-Boot dts, and it's still there in upstream-v3-core-bringup
(32a54a0203d). Dropping the config line and making the node vcc-efuse at
1.8 V should fix it.

Two smaller things in the same files:

- the dts has DCDC2 and DCDC5 the wrong way round: DCDC2 is vdd-sys and
  DCDC5 is vdd-cpul, like in your Linux board file.
- DCDC3 and DCDC5 get raised to 1.05 V and 1.0 V. boot0 doesn't change
  either of them, so it may be better to leave them at the default.

Thanks,
Alexander
