Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797130565;
	b=oY0UZP4ZBCNMsy69S5dEA1dLWXVZLiYstHXriLdbKQ3usUmVCA9CiIzCtbJXHmcdFWVz
	 oqdr4QtUAzdJ+VWsLc87zJiAm1uwpWB1p2r21ZAwhwKqKhjd6/jdf3Uska5wX9VW75XHB
	 3UevRegO+TKiYDzFk2RxvgtxtMUq39/M0WU43YG8XnKBxOI2Uolv4a7eqfbSguaa6Dgsg
	 ZxK/JhG76jUd8AbxDGQSsQ3ojkxNcTOJgLfpbL1Go6HpcaKY6KtxkrLg/UwB4KZhkZOWg
	 DrHQLtKONcgne5ryfUdWy7ZVMDJQz+16W1Zn7XqIlMov0opklEaF2owFg8oSVrDD0rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
	b=wOMeQXsjeIEidjNmo2hV5LCJsNpSLRm8lTwSKKNeWia5GxpnhhKiB/bnNhzZc2+OtY8f
	 ozaiyHwtcz5UidJiU5N096ditK0coIHHDjg6QgbrVll6aWF3xZocUGsax1eZAC4dVqg8y
	 wU7C2f4leAviDuRSI3dyXpH1tBTNtze59Gq2GpPZR4d3yV4ksh4GxlIezdIftUlO5pWwI
	 OxgZO300w3n9d0kuiopQan/irQSImsyxWBsmFlMG3rETDBKA9t58m5PTrfPt6gYHRnzwS
	 fjbihqAX9/gIz+JsG6rBi7yF0k/Oxsr1NwOvNjP2PDWRzPuHqAXesJ/ygTMY/dtPqVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pumHFBzA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1E5606A327
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 02:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1E5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pumHFBzA
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so368780966b.3
        for <linux-sunxi@lists.linux.dev>; Sat, 12 Dec 2026 18:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797130564; cv=none;
        d=google.com; s=arc-20260327;
        b=FmXuoxBF3U/i4iTkH6w3RS/rA2nFm8Lyr9SYb2R3H5VmzQE9iP7+SgXCog21Wz5xg2
         276m3McGTWjh4+yJpynDpkdLxJ9AZHz/KSboO08TuBUwi2JG/T/bCDvsZzGYo/kL2jV2
         ZiknK4jc0A6CJnob/i7D/pGBGSnf36tnHi6t8uzMtA8QxInbfD9pgim4MslI3L1x472P
         PH4vlJEK9aRYi6+Rm0RxUUzWL6f1ynlKB8qyhqoDGzgXRx+nXST6odjuuiw0x38odrQb
         QzCGHtudWrdPnf9J6X58T1lZfcceYWtmW7obc2nKT46ue4WpvLpYN5PRmIgCv3IQTgH5
         Zyxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        fh=0Hwk04gjCYssYbXtpVU4JqRA4YB+oSWuemNvETUgQlY=;
        b=LsHHxQRnnRkUGf/750AdMh4h0jwPqcDHz1lSvWzSLmR7q7ec6+/LkqxvQoflNoliFh
         EGn9zZOvG9YQL0H5nYwe0sIElCzK6MQDCNJN4Cr7jk1J0GudKJ8oia3cftZhZvCxL39b
         zpmw583vBogSuKcOTLN0vB0oNwDRpWHvkSQSBz9vPZtbWfen4ru28mgXxxJ95vpg+eRe
         o9MZ3XE4EG9jB7WAuRLCNznD44UbQJ18Eb2xAknSwT6Hxuu0NApI9XqmKUisik6ESgr0
         HrINfYljUgenCIssngDEOg4sFRc8wpnFc0wdzrWe5KTwViHBJ6r36Yodo1og50zRaxA8
         orTg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130564; x=1797735364; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        b=pumHFBzApo6BWLz8UivrtzKGVwRjSF1V/wxd5d/bzy7Bjq0yx3TCHuNyR+SB+ZFIvh
         Rnah+amlOhXrIHgyE6u9SruUKL4c0ynyekfHi8CQE0sb0pWFrbe3aqb9FEZq3WXjW/H5
         afXa6Jg2+xtWtpPQ3V8fKmW9yW15CB+JIAyFSCh3w6FDpjr9CPCZ3DvAAS0OH6CeGucM
         c65/wu+XBzeFW0gknGsxCfJBv5aV9jZc9b3ucOGECYfZZNK816VP/wq3sNf1tLWh9/M/
         hE4JRy3qrWAWDvHmaE+W4NEg/tLQnmbzt6XLeiQmOgOX6uhMb9f3XWrXsW8OfhGsgXTT
         JnYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130564; x=1797735364;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8YnPfex0R4WtiPxfwPqqj0Dfrd8Zm4Xqx1/4OhK0CM4=;
        b=uRHdXF+MtCt0962AIHnM3Unv8Sa5xVfPZK8PajxeD+L1xqgfrhFREVT0KVrN4EyFcO
         T3mdCZPLpLZW9dJzMAZ3J1+RTmOZdD+RtMBvfsHR0e32mablS8wlNctQ1hzKCxvZuybo
         DAyZow+9I62+0eQ861CmMaDd8g8aZ4iCsuo6SR5I5U90/cNzRTRkpHqIuK8wbNgDjvnc
         Z5CPSF26gzTjFgihfOcIcZhkX39PhYOHmezYcOqYUz4zMRWPqw8QGLmaHMO1XVFUrHC5
         53yuxkDJwuDD2c4s2IFleO6NuYTx++clZoqCnuMWaUTLqFoL2Sd4ihP8dQLy9wPkOCh+
         /6ag==
X-Gm-Message-State: AB4q+uGVH/bz5l0p+jUuZWU9KZFFs47c4C4AzKfg4j87Acs1oeAjTQUy
	T9+BvowW377KmxF/a19XWlHfCnqQMxdHH3rReRzQJTc6mnnnhz1ivKQrT2kuKz2VGZEe/26QJK2
	KjP+J6kJC6qS9vXtxFpwLuUCop3msFpNtVOlO
X-Gm-Gg: AZFdTZdR+WphDaG1BA/hHFmUgP5Ly0PAhhtzMEbH1kZ17FFM77jorqbOpQsupEeOylC
	pQEqBV0UxxR/DxZ5NbH+kZK1F39r/XQGOIgp58MDM1EarmMIBpu/0Qavj2TlDlzqr5U9vGR1Rfa
	wUFI9lrjMoHn/XCmAjLOYOX7wtSYo1acz1PNuzAepiKULWbPbmbBwPLgAN1lLnnG2G743sVNLJC
	3Dfuqe4+jWwEP9MPzaJJyoAao5r3AjfjnJ2JVOz4QRrhBCYQUUblJrTqAqFqqbFWnySpx/As8a1
	hDqDP/m+OrDmoBKmXoEbXUo+c0Oz1pHi4XtnNegoi7xEw2y2IbovWKdl5walUHIcNABDt+g5wNb
	ODHk8fiZigCOdOoAv2FhyN3q1ctA3/mckkFuP2FqmRAOQ9a2uA7j0ZiDWv85e0dzaGsMu7fIo3b
	/I1CCyDQWtGKFfGSXQpZwpSHHVz24debirJ0Ms1lACXSQ6wZn7gg79wFJpkQ8=
X-Received: by 2002:a17:907:1ca6:b0:c55:8b99:e616 with SMTP id
 a640c23a62f3a-c55ede09ae7mr161207566b.37.1797130563425; Sat, 12 Dec 2026
 18:56:03 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: esky-sh service <service.esky.sh@gmail.com>
Date: Sun, 13 Dec 2026 10:55:50 +0800
X-Gm-Features: Aa3M54pbx0YX5DgAGn7WZ5bY5WQx62nbMqV_mWDD4cKceV641o0MazuTd0k73mw
Message-ID: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>
Subject: Allwinner V3s USB gadget DMA support and implementation guidance
To: linux-sunxi@lists.linux.dev
Cc: linux-usb@vger.kernel.org, b-liu@ti.com, samuel@sholland.org, 
	jernej.skrabec@gmail.com, wens@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am working on USB gadget performance on an Allwinner V3s board.
With a Linux 5.2-based kernel and a FunctionFS application, I
currently measure about 10 MB/s. My target is at least 20 MB/s.

The sunxi MUSB driver appears to use PIO, and its DMA controller
initialization returns NULL. I also found an internal USB DMA
implementation in an Allwinner Tina 4.9 BSP:

https://github.com/xzw168/tina-v3s-linux-4.9/tree/master/drivers/usb/sunxi_usb

I would appreciate any guidance on the following:

- Has anyone implemented or previously attempted DMA support for
  sunxi MUSB, particularly on V3s?
- Are there known hardware limitations or previous discussions
  that I should read before starting?
- Would adapting the BSP's internal DMA implementation to the
  mainline MUSB DMA interface be a reasonable approach? Where
  would you recommend starting?

I have a working build environment and hardware for testing. As
a first step, I plan to compare PIO and DMA throughput using a
Mass Storage Gadget with a memory-backed image.

Any pointers would be greatly appreciated.

Thank you,
Weidong
