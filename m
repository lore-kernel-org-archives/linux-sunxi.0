Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798557838;
	b=rEyghzwTZufT7al2RvuSWJ18E+MC7EXnpjQSTbnBRKoejRh/1CFhcVINx+IK4Vxo6cEA
	 WuXqtRu1juWF8E18TFlmjmIRABl/Q5qJd5JswAsShx93Uv71omkomyNL6p2Nq8PjmbKzw
	 aTYJSnTgd3jbfTf3HC1DmD/nTESWQorNGsE/OzzKeMwuwcaupiFG8rEIO4J3TxKMeJJB3
	 0npuSj9lapE93t/xQ+S29fthe8mf2wcoB3IFxh0PXGxn02Vh4zYAWHaYqkyG9IyP9jl+S
	 rK//qYAvR6Sey2rsQxt6BKdbB0om6f6bTZhQqJL/ST49wWsBMPeZXcB65K/uJMDcSrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=BjV5b+YoRUQT/aWryCe4dlT00c5V2enVBiZzb4L58vw=;
	b=Uf2Df51oVfyRVxPaof8u5+8XUGFUi+0a4IdNZjE3a58uxLHKc9CTbvoCkhb0SFrH62Qk
	 +5o8xmWHOplXjJB3LvEDSxj3AWKJjGtyWo8QTyfYrQ0XCOxtJ55O2qWTO8KWBDnYbg6a7
	 t19p3MWU5pb7yNOOxnA4Z66S3FN3vg9JOfcuTbxU8XPbYEroVtkuIXd9zEMZ4UklmuF1W
	 zSYAo47MxHB4FmXn5fTgETpwiZEvhS8SSQci5eprmoRQk8qFA11d8yhkLP2/3hhOyWOVm
	 SB0d2RivGpOAPcfF4yQkefH/MeAdMLzNTLEf5eGUodoralTyJF4N8mA1BdgleR8xtbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlUYmVsl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD40606A31F
	for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 15:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlUYmVsl
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92110499585so69992336d6.0
        for <linux-sunxi@lists.linux.dev>; Tue, 29 Dec 2026 07:23:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798557837; cv=none;
        d=google.com; s=arc-20260327;
        b=EVRNFsZYaG1VUD9ZrMaZivQ5a7Cz+8yCaXj903NESNPXZ38+/dSsp4VW+sw+si0a5z
         yJkBFnqSd0KRUy0bZ6FW6Lg5cOXo+ODjZWSuiZEcEHGc826nMxl1s4fLug46sgwf3Okb
         CyjIArW+Bo2c/vbljotm38QsZGfBIz8D2QNyfzKWbFe+2BKuaY8sHhoK+mFDGXx+dyLJ
         l/TTyCCAL8yZNjtZx9wNjgGn86xQmfBtEHzaVWRQ4DvR0nsc+Ikwcm8E6YpWclY1+w1h
         Kdxy/BDw4Q5jIAQ0JeMWE4fffX3D42pmWjHX/17gvYNImtLo0qw0z9+4WoXSU8Bgx49n
         HHOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BjV5b+YoRUQT/aWryCe4dlT00c5V2enVBiZzb4L58vw=;
        fh=tTko2b7LahzhZXvvjoa8ahZMxoSY8UZff4rmVu3r0z4=;
        b=dilnbHdwblQIilvVf908/4ANjVSwVkhgiWSNQxNN8gioDrmmsyowKR2KLKnUBbT1o4
         Wx/KJwIETod6kOSN/pmZhNjQbQl/hR0oFyLcytI4rDGClBl27UzkW6ernMY6RgBSt9uk
         St8UmTZe+2KkofvkKpxpS6BMpA6emA8UNLZxmIh58NmBvbvQKHVIAsXx8zbfDEpqNYKk
         chk9FeeTWixY7P/p81VbXfwVDWReiByIa3K8MDz5XFj/R5soIX/6gLXf/OuDbSMuzNDU
         ZccpUB2XvLQAFyZVqk4RMmoKOVtFuWkWF3OBGDmQ4H5gaYyhgd4QwzG9y3VNiyixIfCs
         3NOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557837; x=1799162637; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BjV5b+YoRUQT/aWryCe4dlT00c5V2enVBiZzb4L58vw=;
        b=IlUYmVslcSZWZ2FZS5q09YqytfJpR37la14N+FNWnARuDGnK0cshlPhwjP+cNvFBxr
         k0W1HH1xeQxfrqAPls1OXzeDAH4zISQOBY0uBAcoOMeUgH59lUmYhRPqK94ipW4LtC75
         b1Tuddotxt+MLeuZnggm43C7AKEpENMoo1gMmnZMuDXb7lXSEZP2JN75nNxb1vX/AwvA
         NyTMQiY2tRmT2PPLvvHzdB+3qZdWGhgbfBb1N05OsX4v2YGuQFdokKlEW57PSCTdxqoM
         EpnGMVTpyojH/BR7gG9KQ4Ss8VDMLmHWDuvVMhRiujN9KrsuROAd1Qiz2qAEicu/BbIx
         FXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557837; x=1799162637;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjV5b+YoRUQT/aWryCe4dlT00c5V2enVBiZzb4L58vw=;
        b=0f9w77cqke2eD+74m0auN97i178Py5nDB+3ZQsMViAsWiV8vLWlxu+DNIycTC4Pq7y
         8qzwYZE+R9VyATro2ItlpZIt6jNF15+Pf9b1uy1FrwudqQC8t32zoRlzTYw2CxhgKyuN
         beVKzL6E56bY/sYiUTy/p0jmhmPTuhQbWH/vGra0ixWLt9I2R5zBp+m0k9GaO1cYfhfH
         FNC4ULjKUStR/gSKFAI3GWR07L9iUXE2Lind10srigsWaC9c+AwZIKOjqJZWQ1gDtGKq
         ADNV3VQ7lEwlcZzvyqLBcKLzZG5FpVMtgltKpTp+BEDUsoqPTqhajywLeFSkzWBNeHd3
         GOlg==
X-Gm-Message-State: AB4q+uFS+IebfG+RPznxMElgwbttFDFl9ivLCyEilgsXxwfPfAUxDGeb
	E6fB3IMLMNCZme5DYgvh+sQGXHwi65WFEU6ROxtKTdRZKRX9gh6MNLJ/aoif8i5OwA9Ki1Edgj2
	k/NcnrnQdYzsPojjKuy1hGHjhDp3sXC5cxfbOK6vUFNXg+C0=
X-Gm-Gg: AZFdTZcHk9m8y1uQCPdaMVMIb3/bjefb5eTuavCTXIm7Lx37W/NGhAgZhavHdcXshyP
	BPtC5ctJ9fmY123XzlAQ32EVD/V32g+JvWQslb3uHqxXWVMlaCMeeN2adzmY2niUA4zkZO80rrO
	6fNv82VOiu9BVeUvOxJ5/B5kAErSLMLQPYNCqdvgyFchLCs6NlzCkcVycAY6Xo8MNytKr/Xl2aq
	pQ3UB/4c8y61nT6gsbVIwHIldFl0k5GBdozY1nRB01o96zO8bH/PwdQdtowcpl8mt2tmTqQXiX4
	/NJgJIOwnKGYcCgOc3EkaPEnOySgOXmKW5oiqP4VwSftTW80AMI6vXNuuYA8X6VYVlEsJjPawiy
	Bv+JgzZqpHi9FpyDMVFfSKXLq1PvzjODDgRPFGVWrsLRCGMhGh3ZTPVmcAxI=
X-Received: by 2002:a05:6214:2586:b0:926:545f:4231 with SMTP id
 6a1803df08f44-926545f42c3mr364944626d6.31.1798557836640; Tue, 29 Dec 2026
 07:23:56 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Saam Shahrouzi <saam.shahrouzi@gmail.com>
Date: Tue, 29 Dec 2026 18:53:45 +0330
X-Gm-Features: Aa3M54pxJvQFyEJqACj_wch0ts_aBosvhWlGgW50YXacixB5eIC0Iyp9lIMtYI0
Message-ID: <CA+N6nH1vrrz7WzoU04sxKjKqMpQ71QiQ=1XdvreVoLp7Ms2dYQ@mail.gmail.com>
Subject: SPL sector location on Allwinner T507/H616 storage medium
To: linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'm working with an Allwinner T507 board and I'm trying to confirm the
exact sector at which the BROM looks for the SPL/boot0 image.

From what I've gathered, the BROM checks sector 16 (8KB offset) first,
and newer SoCs have a high offset fallback. could someone confirm
whether the fallback exists and, if so, at which sector it looks?

Also, are there any differences between eMMC boot and SD card boot
regarding the SPL location?

Thanks,
Saam
