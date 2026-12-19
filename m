Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712365;
	b=0QbgvHoC+A5FcQ2qb45lVXNPsW15ko9Hm+C0yo6230qvi/0wR215JFfcsEtHiqgCSz3c
	 DnCQcFkt648xK3lIoW13gWyFXMgJsq67dgVfzgosXjGoPJj2I23zO/gXxww9BQRTIyIjC
	 TFNhzsn+6Ok2GoXO3CdkQGcYEyU9D35U5bnGwlyFDpmOxnmoyNbWHQDPyDTRqRg/TMQFk
	 oinIfdidKXCWAHgq5oiNDTMcpyQ7/47ZtZKiAm+Rw7a9GTtN09iF47gwVyB4Rm3ZGzkEe
	 YMT68cG8cVkxQdMZvfhTsHg/27h9TPOPiQ8nCfgM5Eox9085+GZhwRk8npUqSuua6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
	b=sums78sMmmnbn8SL5wK8X/yqX1SnzDRJMWdDQyXzGLTFByog/i3Zc2I8k78y871CB0mi
	 iDXjepgb5DqUYKeodtcR2wt5KsKCWxaKSvgbHPyzZM/H2Wzv/hD12L4wRYG5GR+x4WgUW
	 +TjDF4cJC5DGK3xQTAXspwVMT3Cfmw9pPJ573zRMyvZfica87uZvUP+ywqLWTxCvnY6ut
	 gZLB/wdUt4wR9fe89/UgeNEGmS2MaYGawHfcUOd/nbLYa1CFH2t8h8j3IfjcU7EUDqha2
	 XjrK+TT7WaDGqNjGJ2NCSpybO2omomyarGW0pgq93DFQDLvHw5B7xFAWbIcPfV56kew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo+3KJ5P;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39403606A33E
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39403606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qo+3KJ5P
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so28101485e9.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712364; x=1798317164; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=Qo+3KJ5PcJ9D3a0KDaPtcDT2hVd4B2i+e9Ov9ZIkFbsP4CtE+jsv4X4SyyZlENDFYb
         HYBzPn5cI8OkcdIFHT0tDzUzzCmIt4RvSDKfLDNIDbK8Mxr9whMxfdgulwSfD6Y3fQc4
         nKfw1Qtg5pHC9PUvb7D/Qslw0MPIHOrNLe88DZT/VxfIK1JT/VKGEO6IbGAFdiw2fRDB
         0HtBnb7yjbZsmIrx0smYJEa8GblLCP5w1eEURPC66ZNVbdpbh5OO0dp+XoJTErMa3fbl
         H8eelR8cYAqTYpG9f2HqLsjArWQJmQsr40adxI1zZ51ehBrkKXXuMb8d4BJ99iYfyvb9
         8MTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712364; x=1798317164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yPZ0MREKxbIrS8yhhGd3rrEmDFXWZ2pgnv4nrTduD5A=;
        b=YqwgVGboEnaqTz7BXcL1iBVMXoOVF9+sRHdtO03h9pVaufSsUwX+QgNFLgJpZAS43i
         sThKfAm5OmGYdhK8dkgxZEBbABc3v7TuG5VjQM4nCp0+GtNsLsmP5P8A3fA/004R1xrr
         oqSQOqIVYSgvHLFEEg9yD2NSCsWf09a6yoEOB9zc6pl/een7qZhYe8IbWWopA0lllxTU
         B4YSpKE8ZM7qW8M/D5cOQEttFJjuIm65maTNPu899NU7lNxlF7QOsLb5DG1cbsWUcn10
         hTfUnQWl4HIo4GCSKD95FeQMnOfFoPE1QHp57td3CMaZZOgv6nzcFB4E+0cvZ4Hcy0XR
         ovsQ==
X-Forwarded-Encrypted: i=1; AL+hErGAwaecRutAfqvmp5EJ4KMBshNssxugsCoqWy4YhIhYuzwXM8LHsC3VFnVfweCxy4sWI0bAq82o1Hn1Uw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFtkXp3uAQ6GS3d++4d0aahNSoPhLmpHWtZE2fe0j8ZC/pZEdi2
	sEkfWN0WyMpwPmZaRVA3iq/77ErejmBPRubx3HAgjvvoJhoGsr38D1Ha
X-Gm-Gg: AZFdTZc/Tn1GiHqpg4EJOVwEfWuU0R/JLZjzKTyEFZY8ft3OGvgaOuMveinNqFABHk4
	xNG0Rde77xIqQ2GpOTLAnsKHjHpbFt/0PzCk29P/bXewGnacBW6Kkh9Eb2eWYmfOeZ0VD5w6/me
	N+Josy0VOf5Tyo5eCructOKAdHN/zW9+vtM3/XRnH3rWZlsQJV3BpTJKpHIA0qphLi+7CfzDo2t
	eYB9NzRZNOTZ1ZsFYs4IaMeLMPgRBGdk3wWb1NbcBHjOyi17x8oiT/YKeoVmcg8jq1If1rzvjTo
	x1b3n9XpBZGTSqUsrKYUKBD30jIwoVxEK98+nGG/uwbzXptAB8JGDM3mMVElUviPVsF0//4qazE
	pGgaYbLZYah/X3j5ukEQLwMNNU5cyMmTjXcu/Gy+xw9A2ro10qP5ACZPAlrsLPuoAp4PqMgFPdE
	uifacPFxs8wljpuyMTlaEWhoKJXfGsv1XA9BCrfzo9S5C0lKvFy/ZERKxm1rGaOj1WQA/sjQNkT
	FQPhsp8RMlg9u8OKtZ4FcXF5SVTGt1nTGa3Mk0vusBBjEElkbBlGeRtZkxi5Si06nbXglq2Vreo
	sF4RwCu2Nfb1ewMe1GwLEb/s626pHto/8QhorUEJIhKekFZ0mrxz2BxLu2WQy5bfBxpR+SOvhvR
	1SBMfYG8Etri0pEgRzaJa1PF0r93LswtqUjYPqk8lIU2WrkhSCWgadg67MBukCVty
X-Received: by 2002:a05:600c:a41:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bdb25402f3mr44761615e9.10.1797712363625;
        Sat, 19 Dec 2026 12:32:43 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:42 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] arm64: defconfig: Enable Allwinner A100 audio codec as module
Date: Sat, 19 Dec 2026 21:32:09 +0100
Message-ID: <20261219203215.343285-7-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

The audio codec embedded in the Allwinner A100 and A133 SoCs is used on the
Baijie HelperBoard A133. Build its driver as a module.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..b21a453d6df6e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1138,6 +1138,7 @@ CONFIG_SND_SOC_STM32_SAI=m
 CONFIG_SND_SUN8I_CODEC=m
 CONFIG_SND_SUN8I_CODEC_ANALOG=m
 CONFIG_SND_SUN50I_CODEC_ANALOG=m
+CONFIG_SND_SUN50I_A100_CODEC=m
 CONFIG_SND_SUN4I_I2S=m
 CONFIG_SND_SUN4I_SPDIF=m
 CONFIG_SND_SOC_TEGRA=m
-- 
2.56.1

