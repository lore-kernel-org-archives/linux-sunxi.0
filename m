Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211286;
	b=0675J51i1tvwT6iQYal2daAtCQZiwdvDn3DC789Uqn3IIfZM9XX+CnfLN5HCWWNERp7S
	 CgS8WRcMnzHAnlCHLgtxPCBMGEpLLWMw+oimpIHELQ7nug93hJUztw/NCkpWpEx6pmEpW
	 UKGYRmloND9sGgvCtUj7Ejl/+4oc27hbPnJe32QvK1jB1ab6bV7Bp7NqyeJTLqMezsHDO
	 HuMRAz9camtZk/Z0gMy8qg37/XPlcvk3pnWcDhFSBSbekrUNHSU9Gx972EN2wWmDhfumU
	 kiq0tZOOPrDP1P0F3asACyXhufbCBcqRcS43uEwPx9IJzH6QpEOfFiiwRRunrPP/Wbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
	b=XsMTXMxd+YWfVy/kseeha64vcoE0WGQKzZTNQ0EUCEvfyDRSE2ZV3yIF04tg4bkHEJWV
	 9fSg4H1pUSM4+9cCvGa3F0RWvADmo0kt9zSV4XIsyAGX/4C1a9qJnnm6JnyVOJc2tDFNb
	 ai8B7vRcqqEGA8VBeVRCPwNvxv12aw7tQG/UpfoCX15lZIZgzZwbI2OoJCTwxuOPQ/nO5
	 7k5+T29krSyt1fV2ttHkn5icfZHiUmVf8kajEsKAa0hucHw5mlxPpQnSk2EMLf6Jz2AMq
	 Isg+hzA+q0N+01P9u0+qaqxHOjtPIdalSG1BLPrpkZCXI7wYP5z5GO4jQZJDnGoJ6Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=seB8VqHf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDC7606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 01:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDC7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=seB8VqHf
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5273da69b9so508184166b.0
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 17:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797211285; cv=none;
        d=google.com; s=arc-20260327;
        b=nhAuLlLnO/a83BYS3I8ZTm9RyjPX1S7y6CgE9Mp06y77ApXgdriwqILpT+9BWOPGDt
         7GMR20OP0NZ+JyuATmxmWgp7Gf7lLaEKLcY8uVd43MYvWNdCXBQWrx1wVpfK/ttxQkvL
         e479ovZOIoaPNQkhnA2pMjbq03Ah3raMrrI5D4N60ABYaUREfyEY9i+gYooTxcc31d3A
         ROx1cKwWZLG2gepoB4gX5HcWR9Gi3Dv6qjAnT3rMJnnmTu2QapFajNiaX02TnA4QYVGr
         ncpOz8aaiNSSJEmzoFWNnq6x5I79otP+96SkUp9fDeRKkTiY91155mVFWmBBnFqrZUDm
         RN3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        fh=ZpcQr30m0VGuVCnOYdQn/55SssU7Hudt0vX5wGgv2k4=;
        b=fFECO6aAq4K/1OuDx8mby+q5RbfVcwV+zAGVa7ey3jze33fYSeaoYGnNY1/M0JW7XB
         w6DDm3V7QhU+uMOjE9GP3UdYYBdGHp63fm/q/FyqBcxuBdF8mb0B2zvV/ryu68gPTjnK
         w4XSIMRl9kRKqbCZsOOz+YGfuE3/junoaEi2SYP20snIHmbNa0pD6QIg52MVx9p5YWTn
         yHIiO4QtOX43FgD1EWriBgm9COV6flvEEXe/w/UvrR8E7X/ISsbkBPEjv/wX3TnXMduW
         DTujV3cU/CJpTKEgMzlcWoBEW08QyJ8rFg0pmIyRLwsmt0hGrVqc0niDxZc4AMq/NHZH
         uTEw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211285; x=1797816085; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        b=seB8VqHf+zjs5U8qKwKP49TZsLvPhWo8mB32Eb9jdCiuqUZ5852am+mb3XidYDhVe/
         OplZlRuwG9J9bKXXv1Z/FvMzppbUu1KsnCm4aghV+Ur1vqx736UfHLQJb/II6eCFbtzp
         BKOzG4oRQTgpVIsgYdqwb/3FecnzxRtmyN3ER/gttuYaOrmqic3LDnG8erp8zJhIobb0
         jpHgI/LrVx/UNQNfyXpP/yUk11aeXT2BWmIKvhyMdAAuaTCbjRE84Z6I39lTrKfY0+HO
         kvTjq3L4YVMarRjEm/QCMsfkFqRqkg848Wxw+jtIb1LfHLX0kDOM6EgxI0qDnSfbqOo8
         CsPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211285; x=1797816085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oy5f2GjqghVRHqUoMjMznABaNx4srqPWX1t+7pGDzvU=;
        b=CXjSe0U3rfeOmOGBX1FSM0mukpMoiQx9tRBsWj98j4swe3ugPfS6cxldG3HzRyqaWB
         995AgTi6CvoSPUhYJQaZBKG363uZU+OZLi7Y3rSHV075kASc+elTPMgVH9k9wI/iFzTh
         HqcMAv00vwuaLoeDATRfvGaFTxsSMqTTtT7Ou4GPX0bD0JNVJbLVcr5UR1pzqJYGrkAH
         MVZzXDAuVRfkiKwQFNaCFqdZfPvvbqlTOjO9MnHzam9Ld/zX1G6SqxM4T0KsBYO8Q1ys
         xHI74V1T3BR0rxyHgZsqOKcO5KkX8A4fyddPDRo4KjVaquhrNaGrE1mr0TOTb0kamByb
         i0eg==
X-Gm-Message-State: APuU4Z/wtBBXcpyGiYdg+d08KK7F7Q51Hdlm4kNor6KF5f0czDZr8mOv
	Nqw7cwpxKuQv4mbODp0x0EaZIoeKTXy9p/vzz4G5GuU7vOgWAzAp8BXGycZUKCrTznRX9WTjXWn
	8RnofJLyHg3HOynbJ8tLtHBUFtAgbq2s=
X-Gm-Gg: AZFdTZdi6aWDGRCdzgfN2MPooFZAddC6KkeZkqanFS3FfK/BS0LBMV9bmzpAMIsfWce
	uqvVKgE6icQIxTPG5Z23Tsfwt/Mh86yARKAsaIGh409g3NVcE47AjB3DQkchPvuJLLOo3tvDd4e
	gZrUVf/VMMa4CVWLXVzHcG4NhY1LVQPSSU0ZtUFucrbifiqufDpKI5wZqRrK6A7miUJhhmt0Vg2
	IgGi3HMp2/WTdv4zD4wNuXeRiwr1B67n55eMH9E0M2/Pa94ACl7sTzC+Ck6vt3nqxw1BvBMv7sM
	17TFgV1MiS3+mVtFzmXrcXsnzUX5d+WyJobPIwWi0lJ+eiwsPvk4IaXQI69MMZOFoKvWcI1V2nG
	4flRiyrQAnb15lJ5w/OgP4aSqrjv8rzcmsBQYc/34GUysrL+7zqEDp0ACldzeZw1RkH9+GnRh+r
	OslCoHfuK0pJ9+2ouiGKiX8DYlLdGjrX/AFz4IkHkEYPvFRWyms5fjEcW2xDr9
X-Received: by 2002:a17:907:7ba6:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c55f3a03f3cmr269204166b.49.1797211284590; Sun, 13 Dec 2026
 17:21:24 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAFV4Y8cdXrouhKZ_EaRD9T64gAZkggjeO9mkDVRzaBRdPAd6Rg@mail.gmail.com>
 <2026121304-likeness-jester-8562@gregkh>
In-Reply-To: <2026121304-likeness-jester-8562@gregkh>
From: esky-sh service <service.esky.sh@gmail.com>
Date: Mon, 14 Dec 2026 09:21:12 +0800
X-Gm-Features: Aa3M54raxaLhFrhWBB4dssFq5TSgABzgo6pn3io_4TLO6A4nGilw_ALmdShX4Xo
Message-ID: <CAFV4Y8dDwT5NfnC5HA2oU+s+L5Ph+OaGA2zEfOz1CBFxLHuPVg@mail.gmail.com>
Subject: Re: Allwinner V3s USB gadget DMA support and implementation guidance
To: Greg KH <greg@kroah.com>
Cc: linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org, b-liu@ti.com, 
	samuel@sholland.org, jernej.skrabec@gmail.com, wens@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Thank you for the clarification. I understand that Linux 5.2 is
obsolete and that upstream development should be based on a current
mainline tree. I am willing to do the porting work on a current
mainline kernel.

My goal is to add USB gadget DMA support for the Allwinner V3s, using
the vendor BSP implementations as a hardware reference, and improve
the throughput from the approximately 10 MB/s I currently measure.
Before starting, I am hoping to get some guidance from people familiar
with the V3s platform.

Do you know whether the Allwinner/sunxi maintainers have already
started similar work, or whether there have been previous attempts or
discussions? If so, could you point me to them or suggest whom I
should contact? I would also appreciate any advice on the best place
to begin in the mainline MUSB driver.

Regards
Weidong

Greg KH <greg@kroah.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=97=A5=E5=91=
=A8=E6=97=A5 17:21=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 10:55:50AM +0800, esky-sh service wrote:
> > Hello,
> >
> > I am working on USB gadget performance on an Allwinner V3s board.
> > With a Linux 5.2-based kernel and a FunctionFS application, I
> > currently measure about 10 MB/s. My target is at least 20 MB/s.
>
> Please note, 5.2.y is a very old and obsolete kernel and full of
> thousands of known vulnerabilites.  Please use a newer kernel tree if
> you wish to get help from the kernel community, otherwise please work
> with the company that provides you with this kernel version as you are
> paying for support from them.
>
> good luck!
>
> greg k-h
