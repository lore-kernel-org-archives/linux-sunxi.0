Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798747150;
	b=41NRaY8zDXQwcaVhZHdKfSpYGEmI5ecXYBRgYgps+bVIbogYWfnTTQEjfqBfpg2NzYyg
	 xvSex0TBnq1BeqlDSxYJEq6EQpa5x2tRxjHyzFJmKJ52QJiWLyNPPRBxie7R0hc9nIAhz
	 PG3ZuW+1uLJ/2XjMf776ZpseFbp00bz9rOBLe6rcJmsFmvxcXRNF4DYQeAtuRdQDgFhNu
	 40BIS06t6O0QeYB5ihzZ7HREK7bsb0BC7NdVf0BcsbMkK5uIBi+jswYGTwc5QM3P3ra68
	 9MdvfCBLC0MAoIa3dUPQDFTuP0dR+grbk8nMPyciTJgLb0IFqHBuJh3BNh4657QYPDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798747150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
	b=YazVNF8as3mHM7ravyn9WwjFxbeBjaAM7MfFMJ5y+udZgIaGaN3vjvT00ZQArJczt/CF
	 9N7/B9VTxnQ8vTl7s/N9IntOPbSiXEQs0i75g0G8mnnvDnIWc157x0qlOnGVHNENlkCJK
	 lKvQtnnp0WvftW8G5hT11ULnBEUWBJ3VspcpUFhEUZ0baWJsoigsjlElMrmLH//brG8YD
	 mKl5XFvnzgWuIhSV77U+Zex9GYj63kI5XGRFZaiJvhs0V7LfFuCSuU7Lcwi+mc35ZBIQz
	 +RZjCLNfY5RqQP1BQ1IIanSIKt/LAlOh7dLFHDbSpeMAX7Gm62q0FNi9WXVRCBwe5pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bpRGRZ/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE88606A683
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE88606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpRGRZ/y
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866a9a463b2so4469349a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 11:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798747149; cv=none;
        d=google.com; s=arc-20260327;
        b=aVUF4fDC7q32gPqQwpdyVPeRDtvGNPbyLQVoQahoahpZclHMXz2yD/K16f6w7yd+O/
         1eNUZmIHC3hOeC0ELvUz9OJf0j/6zYhjP09A9eQKC5a5Cyi5zMtjVRUz2SO7WfiAxdNx
         bZQCEo9U4uKLXrBsKSbOSajEGA2NOiJRHOMeGKjXX/qGOk2kDaxkCPeL0ykT1n5PHr1f
         W8qkvW+qN85FNL5g1nGCUj/HgVqGQvskOAlgD2EoOL3o/ldVirC1nRze+75Nx1FY2Q1c
         glhu4Iwd5fj+zXUgmi73CjASk3Gvame+ssbJbV1TU5wEwqApARryuCTzUDXDlsfKJzjE
         WmjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        fh=W26fjoXQW49590u0ZEKp8BCf8WPs8zhISDy6NjYABK8=;
        b=lzL1ImVNqskQulS3kq39TDbbY2rZ1VhatbsK0Tteug4WxqK3uYgtxPmCmzPvxtxpIs
         04RPsaX/44gc96wZ5br0q6iIVDbVSUVZA26v+3Bml5BWtBEWBB2JLvDnMqutk4f0/MNk
         p1Yx9XZu6Byk5T0sDlq4xE9mhRl2W3zVM5p/yW5rUX5wdeguYq5YKQlfsO/seESfijZr
         wYIRQi2KBwfxVtwvhJo9CZW/44ZGngBOLPPfklb0ydfRrttlKCe2Eg/GORWZdzve0E5I
         c0X9HmoktwzK6BAf6Tq7Dhwe+KZr/DLPaypD76WLPDCwFfEsVSOlbdWGh4LuYX+FtE3S
         DIng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747149; x=1799351949; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=bpRGRZ/ysgmpGo+zaCfz8HqDVpOoPPsjROcyJKHs64pdiCz6iGjbHF9w5YzzlkUzIE
         mVulOI3H0F2sBEQ1kbigW+AQoZMQnE0ZwJiguyDxiPt6ce+ljVu5hOfuhJ9UGOEiX8K4
         xwuJONyEFCRhTxQIDES3lAw9b9IOGCkvPyw9vo/GZ5TaSAJUmgpy8vKSKN+lSTEkrxVW
         S3F7JMSDnksC3iM+Kq508jw3z5XfzcLwxCdLFZwTfrkk/pI6v87Kshnf1GvRTngKlJX1
         hCz/ogyeakTniBSdGJaQAGllAwsMctFSmejNL8LoeOIqkdzXWMElquZMsxsSbwswV0R8
         kNDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747149; x=1799351949;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HsKJ6kShSOXg56epZsCRTxv0ujhBZkIESFnHczlunrk=;
        b=P61wIv5r9SdkEmBIeZzUd2i3VpNE62CRRQFab7bJkUeLILVtLmdDlfrS938Mp1Ln+R
         3RP8T6fSMmCXrI3NoTXd+7WSHuwdOTIy9GILJh9zgHALaL6qHokFWZGypoL3V510WzaJ
         rJfpJZXdvuNyz0j6s/2txBnwCreUHPSwvD+lAhmKw2BnEajSeZ7qF00+kgIPmP4eRYlr
         2/Ph09bPpGUD8YbnSVC3Zs9WxDygaL10cew0FFkwxPYlO3xLuLtDI9YMUcUwOcgEYJVZ
         Y05eIRlcGtE7IR9xOBusufAt7wRY/My+2jAvyemFhw4IfwMROlVWpDTyfdTBY2gEA2HC
         sO+A==
X-Forwarded-Encrypted: i=1; AL+hErGVQFKvA6FPtl3o1ikJYxAsvIdrcTSO4IALVrLSq03U4ikL16NJEeoUWszgsXAGsNxxVv+bfyyUWav8JA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGpI09m3SzC8c8wYdTP+qNWfuTbOfXQxVVTn2SKg6RPAmvlXT9W
	IBTreV0T/hqWJEXf5k2xMD5u9NylgJ3Mpz6UtqjWcEXxF24eVXsnBjNn6wvgH2fzY9Rt4h9qyel
	RNBAAQ37mUzcuPiSs/DOfM0oFu/dwyj0=
X-Gm-Gg: AZFdTZfmLODlb76+M/2BhTwg8wRtzoNqJ1h4LAZoGCqEaKIQWaxh3vzTZxYJxDiNsAK
	xNfcJfWz+6F394LO40pzAHTSyanCSOsGtHmCVxWvuqwvPUutObhUQoi+NVKAgsynSuCLSlzxufi
	h1e5mEHz5oTnZv6dfgkacrDSyjFjxg8ik4TYzlNkXl8MFsi+5rUujTkZ1u1E8x5LbjyuyUl31lJ
	PcpsPt3TyofisdU6nPs8GzUnjILdiuRFnjZHm/KnuWDGKomRjn4FQ3UBj5OuAdjXhRkklF2HsCD
	qrqhKMJLHUYPHcLs57sU2yGH1D8U/NXnB/wyW4XIwu/juk97BfqVghgMhJyLv+r1LXn3xcTA19f
	VOoR0PNNwqkW6qoh4DR7MfFDHk+yZDbKRSRXk7ND3owE+z8m7jMeOJPQPhw==
X-Received: by 2002:a05:6820:2221:b0:750:41de:2dc0 with SMTP id
 006d021491bc7-75041def8c5mr13636457eaf.13.1798747149096; Thu, 31 Dec 2026
 11:59:09 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz>
In-Reply-To: <20261228171740.1393396-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 12:58:34 -0700
X-Gm-Features: Aa3M54oSqG8hNwUxZFpblLPJoz_bPo048A6jWSKaNOpmqpCoUp6ktRBKPucWoMs
Message-ID: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: leow149@lucidmail.xyz
Cc: ulfh@kernel.org, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

On Mon, 28 Dec 2026 17:17:40 +0000, Leonard Widler wrote:
> If you have time, it would still be good to know whether Wi-Fi probes on
> your RG35XX Plus with plain v7.4, without my patch.

Yes, it does. I booted an unpatched v7.4 on the RG35XX Plus with the
mainline sun50i-h700-anbernic-rg35xx-plus.dtb. The config was arm64
defconfig cut down to sunxi, with rtw88 built in. CONFIG_RESET_GPIO=m
was left as in defconfig, but I had no modules installed, so the
reset-gpio driver itself was not loaded.

pwrseq_simple binds, there is no "reset control not ready" error, and
wlan0 shows up and can scan:

sunxi-mmc 4021000.mmc: allocated mmc-pwrseq
mmc1: new high speed SDIO card at address 0001
rtw88_8821cs mmc1:0001:1: Firmware version 24.11.0, H2C version 12

Thanks for following up on this.

Marc
