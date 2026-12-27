Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409641;
	b=PLxfIDM+xWbQf8NImeKVwNzsYyvY+4giSj33wy1AB0K7Sw2f3cDk04YjR49r4fEzmsgz
	 SBo4bECAnVGMzmT1aRIPLgz+dW5E/CyFPtQ6qTYpUjQixGzEcHSGzn3RA6ddvHsL0lkLt
	 MPQzMjkz+L5IXkotk45/BC/CmJlXMpEHvzwarvTTeJ/rH8GScD5zux+htXuPqCn/e9JsZ
	 Ncf+Wo6YZSIsQMqH7cwSY211NJCzl3YBFcQQMsniA/ujYaSHM0c7kK4LPFRhSBpaT0YKV
	 t9IBdny2BfmCkRdzy/HVm0tQUzRbLYIH9Z03DC/thAP9Gap2tSK7dZaJwRkU1CxFKyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
	b=es4qV2NZnkrlHfBcCMRDu/jjJSYtFJz/7mGlNYChOmX1//LLd9lkDpN+GhHCwUphjzQh
	 yXGOLtxzifQW2iZ+83rf/8aZXIHZNTSLnsi230VMXMbq78io6df9bxpDjTVokvW8pxmvX
	 lQJMgj4s4P6nPJHGwVUTomG+XIhPasHoklu/tc+tbxI/qTn3bp0qfNW7U5+2FUjLA2kZ9
	 qJehcTQ4aWDmk1l/0b4pRwHRpAf1MWdIqZEDm9jWd5sXcdlwUmTAJ1MRXGR6aoxgOEr0Q
	 H1MXLp7JJ25wZLKZBhGggS0ZfoV542JZhbwOoWSZ0wlk/Fp+3aqR2OyAWASWT7gl4Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad+V8syF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D976606A32C
	for <linux-sunxi@lists.linux.dev>; Sun, 27 Dec 2026 22:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D976606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad+V8syF
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681ea3db2b7so3758260d50.3
        for <linux-sunxi@lists.linux.dev>; Sun, 27 Dec 2026 14:14:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798409640; cv=none;
        d=google.com; s=arc-20260327;
        b=G+YZBVFIV+PWkv1nlXErCrrqNwWWsXbCn+eFvanY/2CSukZdQDU7zmuHtgnR/0b4W4
         p4HBSAh4KSEtrCMGs2QEW2CJCfrUgyl51pPVThwuCf6PrLnfB2h+dnsL0BfwiBPi4gRh
         xFf/Kcpj9ZRLOeKME2FqmE155JAqLHul3qDm3Wg5NtHXSAsz9kpVD65s03JjkvsdgvH7
         Acg5tdfaKriMu1sy7qDp3zp0rmXsf12Zm/MvK7uEN2xT9JGRGjysD99FCiTNiZFcikqe
         Hg2txjsZaK2gkyujYRQDQWF2AoHDfk3hgVlznVyWQQ0D0pWp7o/xMimUXdG6ADAJ1WtQ
         lzsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        fh=moZqKPketbUQRFw99rP/s4ybWgsSF9xA7gLWgbEPOMw=;
        b=VaAc/joTfmqmVDyfvD/iRK6gMILT6H6OlKCFI3cuUpA6Ziw3KJNfDhBdkudgg2NScz
         gWEAYn5WYe9t8D3/9qH/1Rp8w9SKV4pbwPKURmsfndnX2ZEJAEvdt6/NGbX/RgHZYLZJ
         bKN5b8r7b9HLiOh0AnLA2aySjLF89OXtmXEOQQ/l8RkJ2yocWGyQ4ws0RLbt3VsscTBz
         WhG4Pm6NRQ/jpLSOPUO2sIOXkLm2rKwfma585nfQEW2xCO0Sf1jl7wITbqDLZccykh/H
         Gu6wmUxxLBJFPqXnfLswI+o6DipAH50ddo8ek2O9HGzNeHpoP1fg7YUKLQlB91GzASBL
         XfZg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409640; x=1799014440; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=ad+V8syFzCjRTdMeAjlZePrIu4HLYnUqp0Zbv9cV+vnEjwFqxwV0H0FqyG82WKrqZc
         Bc37qadL4y61VK0fYVRkiHQ63w+VGJn5N0349kIagRK0uGXcQpd8AmHhoOYwwrzJ5D6d
         Gv2vZvtJOAFRX5qsyFE7XBrfrwR8FU2/EZ65+Ay9zJJr5NbQ+bS00tPU62ai+jKkT52O
         bpTK//Kvw4+b7JhHsaKOniBsP2Gy1ilEDDIcV5o1iQvUNTBvAdTzYj/c+arg9AbPQvok
         0sTE8HT9FHNBYUO5mTdhrNlAFkaU0eL+GsB9kuIN23U62agdEb7XrlFyjypR8J4xPgNc
         KhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409640; x=1799014440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9tMwnIsbdQBYvxpJm95xVBx5ch32Q6Jz3CfVVaFUDc=;
        b=ams8pkXWuy+cDBzVECA2yMlRD1WZciHL/1FhCAk7JfIu1DFvoaKufCHjRAFq7ygv4V
         ZfsvQB0ADiUM2bprO3UZooRjHNCygPB7nbk4cPzrH7PmxdvYPidkCCSicQwiqJd5jxsF
         /FM70ZouaRdHk4M5sGAyxpsHNfu+LCo81Jz+WJYGdIqOIcznrU5Z0mDQtcLeAyeA5JQu
         gp7oHCXGQJYn/LxL96dNZrJRddNJs8ClbcZgs8Fojj4fuy47b5w767Z+f49CTVjg4u1l
         mXY9I9wXN3yz5H7EZUlK0HsDRO2hUH9W4z+knxjvssNKgOInv3XgpNdpcBfukFXhVhHo
         6lqg==
X-Forwarded-Encrypted: i=1; AL+hErEJJkeiG6oKjVL/nynqMJGWhmfziodmXUghw/p9c4xOWP5XaHaBrVrYSGgAZw4b5hTIyOTKL5nfqqdWvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6wV3qPjrrXCAOhdEhScvpyaLvv2vt/ShBhyymoK59wk+PLOY8
	nuUEywxaWoKcHOAGG+DYl6Ogx/0bnsruPyZp+NNm2dFJ+Flr0QNRlFqrsWqdbKX8e2FP+kUdxFG
	jBzrYMVw/RR1KGuk6fkppFgUbGj6CSA==
X-Gm-Gg: AZFdTZc2qoBN5VUmY89j0cbUc72yNUui1fEogU4U8+6d6nwPqauSMtaoFQKjXHsdSwd
	aDohObT8lYWd35DMFGMdkqAkiOYbuvZdn/Ckkbtq0A5AJaea9jJjOM82XeQG0zKop6i99s6wKqR
	yy06CiVCk+aHAJJUg87tsz4KUUOil96FwFS59xRjOxh3PjSLM2tK4oQXuk/Lw6xGp7C1szCEFa1
	20jM62ZvaVLMB9cqVhTziJfr/J4Dd/wuZ3cTziADU0WATgtSR8kW2mZpKgJImAXme5MQWID1lBO
	4d+4HMEhA9Aek5VYuzKlqeRl8DpCYE8n8/s6kxtsNK74ZuMYRnpXEYxruwzj8LA8zzIIU4v8stH
	yJBKIZ1wNxtHPr6EqrAPJ32nrFWY0wYxix5I2RdJwEidOzfwiYTItg0zhybNKWQZ9xtQ1oaL7Gx
	AXLa+sFPTV32ZXPztNwtz+kax0Tlg4HGzuwTYI
X-Received: by 2002:a05:690e:4804:b0:682:2a6b:33f9 with SMTP id
 956f58d0204a3-6822a6b3a6cmr1675873d50.37.1798409640338; Sun, 27 Dec 2026
 14:14:00 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
 <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com> <2026121759-carat-promoter-daf9@gregkh>
In-Reply-To: <2026121759-carat-promoter-daf9@gregkh>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 27 Dec 2026 16:13:49 -0600
X-Gm-Features: Aa3M54q3zOkj9udySfCxCD1Uq6qnenENGvcNvtqw6B3qCjjB39ttUO5yBYCtmyM
Message-ID: <CANxy8yTzXOEh7KwHrvca+2t0zaOL0pWQaRhPcOC2L5LVajjk4w@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Fix it up properly please.

Done in v4. It moves usb_phy out of struct sunxi_glue into a local
variable in probe(), and adds the second Fixes tag:

https://patch.msgid.link/20261218-musb-sunxi-unbind-v4-1-4c3edb431010@gmail=
.com

v4 is only this patch. I will send the other two later as a separate
series.

Thanks,
Rajan Y.

On Thu, Dec 17, 2026 at 9:06=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 15, 2026 at 08:27:05AM -0600, Rajan Yadav wrote:
> > > Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add s=
upport
> > > for the Allwinner sunxi musb controller") instead?
> >
> > The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
> > (v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
> > reference, so unbinding the glue did not hit this use-after-free.
> > 498dbd9aea20 removed that, and a bisect lands on it.
> >
> > You are right that the probe error path is older: it has had the wrong
> > order since 744543c599c4. If there is a v4, I will add a second Fixes
> > tag for it. The maintained stable trees have both commits, so they get
> > the patch either way.
> >
> > > Can the usb_phy field now be removed from struct sunxi_glue?
> >
> > Yes, it is only used in probe now. I kept it so this stable fix stays
> > small, like the mediatek fix 9e849380e3f8, which also kept its field.
> > It can be removed in a later cleanup.
>
> Fix it up properly please.
