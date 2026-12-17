Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534617;
	b=E05AWl3h7K5vjXZcAPpkmxas1thk1enBHvbriSrhb657BU6HIvygkRH/xxotNbjwwFrO
	 uC9MMIjI91nBbKTtIXFw8DVqGBjp1iXXJs9qS2zWMotQJhWJN7LzmK3rZVgOiecISFP7c
	 sf3MyxdoB5HFFW4r82H3/XrdpauJMDzcHLWTpjC6fSs7igqQlHh2OZ0MCeZecKrCuZS/+
	 WB7w0nRocijk6nuym6911N9luV7ekc0F5YwAoCl7ZYG4GQ4teaBzzomal4kUkAL0ds/C7
	 yBx210gyO7N4qZEbCklVBgTHQSjgDJ4Vfne/xM2PI4V4Dp/z6TtCoFWq0zdX5nGOABg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
	b=YIMDBOZNZ6V3vVnBSnb600naEc9tQgriZYbcI/wTVfjE52Z0HzgSIC65WWwRtr2m5pkX
	 493bh4cUfGhyCLlOaZ1mDpihN5DlVIcxia4rmiX2otJO93ehTAHDgorbzx1Fexi8ZZv9b
	 MpvE1L5sSQ2ep/PKKaY+Bv7Da1UEFITTNYbdoy1xVmiNU+24AqOjVgAM0R2/6KP3tIpiw
	 d08VnPTZI5nw+zgxFy3Hxu/vhp3Lk7jm/G49taAnQc5pBUnE79WHWfhXTnfYW2uoGBnLm
	 G2ZEu35oWz+iI50EAXwXbwQO+dFbdiAiQT180YtRT4TXG5LRllNar4tpWWyX4cmOnyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsSypWce;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B31606A32F
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B31606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsSypWce
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f039516555so380656e0c.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwTN4TQH0CYJMsPhs1W/NW3wbD5s2jXaYdqfSrt+5VjbJbIemEIIdYdUE51VNdMHBu
         v2sCqJlWsLg2r1qVjWfVzalqVgmubc23NmN0JdESsx4dNDrjka0C6i0MP0Q0fS+fAl0P
         +f9HQ2QB9kPKuVvKXLu+Kusl+/mGi76ruWe/BGITPUg8AkpSnw9DSwiIo8ZoS7CzMjGf
         zX9/O7Jj11h+zHO2HXPyr9+T4yMbOjVFQvPSt7DstGbmKNBYOpRcbTZYPTtbvxZmCtZI
         c6mTBybwd+iEYnpAGiwvswnUzjwaJHuqTigljVfvsYSVXAtMIOmWOB2INCOQp/unWfNN
         82+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=pM9I6B2BxhB/K9oWwD82/OHQ1ps1iZ3oSwlGiCCrV8o=;
        b=W9+zLmyPNjbhpzDe6UgqSPYjCZMEpCrZ2oMx7mKsjsXb5qyvxI4h61cRIWXoU55xur
         6YdnO3Ew9IYMLdWRryFb70bjqn2VoRxD0asyl6QPtTRjP5yM6vOmPk/ZFHBXODPdv6rA
         JkDp/CEs9m8IZ7xRP472lbZD9cCtzMnXzBi3+VXKOHD/YvgPNzhD0Pvrz1pUQk4aXsVP
         +OXRYuGAPwlTy/c0KBuMP6TPMztg9PJaeUBHJoGdKs5uqJKOMmXVFWHRyybAaa+MpsB3
         wv20TT+Lifcn51DreIPeWjS1CliahOJV7/YU6/t/fErrCygTHKAxXRaTS1BesGuTn2dJ
         IsHA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=QsSypWceyHomv8eXXrg/ElfWJnDZZcuygQ8T0VlKd+Cb0bI/EPvks3NBgSyxVzdPA7
         xPWhJeS41cGzLhPtqWXunHtOPL/bW/tstw/i88cZFybHj/oy5EWP5iC9lekgD4Xvb7Gp
         XcGhgOrItRLn6o78mnbGuw5EGn+3mKOjdoTQzDadK9pK2w4nwEhffES2/yMNXYYBFUvh
         04WYXvy/lef2Arbs/XgR35SsgJB9JbCMcL+JzSn6Az4gg9m73z8o6F5BuA9Rjy8PYc86
         oVUr/MFpQYt+MaTX9Z47gObUUCapJ1sUZDWXoU9edVEzw44u2r3plSWbddbzqVWcggDJ
         vgKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=2r/w9LVfjKBs3uoyQ2ihVFccRe2AwFB3nYc89B8f8NB9hH7OJYvqSQRcGStKILtFk/
         Sh8dlEkOR/OK+TKxCThxqcegf+g20aWVrdJ26UFCiq7p5dxoh8sD5UCZRQDo46U/b74L
         nxZMYt9bYifh8bxkOM+VtAqGSPYcpw2hvkGWnQrXyp6joI+RUyz18qOXrfTrGPJsFHR7
         2KSVBIRKV5sQ73tZQE3tiinZUMKpw/fj/S+zdmKk2BFhwwyJySn1yVPUCBnf3SfxPFu9
         dqRd0EtwvqPCov0HS7e1TPPy/TrXfF54wPNBPMIqZwddw/zfRlhAW7lSYZMZ/DVP9Ojx
         DnGw==
X-Forwarded-Encrypted: i=1; AL+hErFbxClpEhjkrCqvDpKZunDtf9VGdXJKyu66y3IkDu06C/0lxrLDfs3lxpFiR65GqUM9rGGMkUjJeXAKOQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFlupKfs4ynnhLzXyEses1oUmqH7emcqLb2JDP7MLOWRvWMEqjl
	1sCCQIHUHvRRt/zQM4XnXRrEspiLRqtcLCifZISNSgNo5ROTWPS/8Lf4OqJEStuVkGUbzo8h7fC
	eAxVEvyWKhE4LOqtgtHnlhsS7FBC/WpE=
X-Gm-Gg: AZFdTZdCFX/BGPQfViwSwu12klbGNnyP7DXsNcDKy/+RdQ9bxbQsH7FcvMueOB+pflR
	eeKHL0uRyeGj4p7Iqtg928Ybzj04h8ViQhwAzOW8q1Zj1H5TAgSPK7QeWfjkO9JnbF03YV+pget
	Av3MPNB5Vcf4KwyS9XT9aHAUifYJaflIxfN7Nqt8SINlmNdUeoBBblYbI1wqAIReISjmQ/wemFG
	ety0O+wN0D0tSdzVhNd+P6DkeXa0hpo4hoKxhs+B6pQM8u7f/zUFOfLCkQi1C6lIaYkVnDChyqr
	eW8vPUG3wYPlxtX3b9yDrWZGty7V6cvynEB1yWYSVl3saBp2Y6sgXUspNkf5NB3WIutaBaRfE7n
	uvBPqwjAqLF0gF1FGNPQUYNWQs5He0LmdodnSqrZ+rNTxQk+WRT+Y4ZDQ2yNQMq/v4Gs4NYybuF
	MRlsHClJFCX6FtW7DGUO8y8IEkPPEKN/r1XoEpPbGO6zfI1Hoxau6GSJQYBqQVqi7ZxN6jYRfLY
	kB2Dhlghxgmbd3OrmDzhDBxr4Lpu/hMcOtxicB3jANsQLzfSrmY
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

Added D1 support to my series[0].

[0] https://lore.kernel.org/all/20261217-submit-h616-uart-fifo-v1-v15-0-619=
03c94db4a@gmail.com/T/
