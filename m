Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225221;
	b=Gzci0q2HCKj/J5pQBOhcgqd3MPWYqxnbfn8Bi5l6bkdGdtPFZljKG3Pv4mL3MMYoNXNy
	 QZ1nAOg4RQ0FuxBGntgIhwfa+8MmmfjVU7dkv3NH0kyRHKDBhAHU02RTgy6BFbiby8FZ4
	 eCXQkX2YxnaVsOmUB5XFWU/28Q5NpIpwi4/7MQyfL+UWA5Bj6O+mJsf8gTBOMnb6kHYCi
	 3qTajZp0ZHWUHMMzOs3dLTnm99WNmiwtRqj0/yYHym6/nhkjmvew59EmhNVjbnx67ZtYZ
	 aahcdJ/HkGWTb6FoKK8KWRgkCJmEZJHFGK7qwHEBjvgDYhLPfLDPsNKodWdmrRIAZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
	b=J8PthjjaTgRLDdPJ82KbbUvhVAqXTnAjQ24s4tNmOf5iRX/sQxyTABPKXhqT/WPUBT0R
	 ci/a3LiFSwHqf2p0RyY4bj3O0Tq9opJ8yZbgAQ6VP4rZP3OXiAKfhWuRbBYHHlB6f92/W
	 X6vjCX6rgAMJ9HxvxWjR5uxcl0Mikc3bFTeD6PpXPdiGgkCvLOXsu4yx2lRAqzTcvQ1ZY
	 EL4yYN/gN81kFU+j/4wl5XebBuC9HqNu7+DApM6gcgDtLopL1PonGb93XUogbS+evybJu
	 nDhXq5+Y6BhgmT/VBnDXgaoJcPfUvEoN+uHBq/ZvdQotPuI9ST83U1jaTS+feduPV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkBA1I4;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD479606A329
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD479606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkBA1I4
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49412eb1474so8905720f8f.3
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=jEkBA1I4AXuKXtgu84/RPNkXzjPuaVll2EDN6kPbUtCNeygPrEdqdrQJMapNhYx9Ud
         /wy0HhRbBAMek0Ub0pOvdUTq9mvz8+00jpTft3aQplJsHX3q7uZ4ee2e/rJ7ymABRI8N
         2+nd/jnkdaNF8EQjvEyFMxEW1K/f6DtjRDMLtpk5GtLIOVzkZUzDdilQvG4eq6MXTMd5
         W3nfBBfwXvZKj87PEXjmrB4xcLlOKhggaoBs+jmD3iyuhakxxrC6zVv3Ldm5G6kYwjEL
         8WFOUY01KU0sNVNyOHeY3pNFRlITBWGWTW7XPk10XC/Q8XnSL3y8kltV4ZTCI0qQoC0F
         pKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=fBaaScWp6W5b0vPUNjUmpC1PtgleShreB5x9ndpIj910DG1GqIsjnmvny9KfGd5qHt
         +UAI6cEX8l5TMqfRGYJcIMKkaRccnEpmWrUlgYdLkz0OiU96ogfmKYm4v3eufBG3k1+c
         QPOj0Heq2HMy1InQ1iQo26RU0CdbTySnv4YR8P07m9AASKxUzrshpg7VRwcqgIcyc6dF
         GYyDjxNIcYperCniZzVoMfYaimZBcMGVb1W2gLAXxtk/dzoAjOUCU81uXG1BVA5rwLuT
         vnipDIheAVXz9daka7vr/H0XksdicxqfVGPCGVI1f9xjqXMT0amzshH9ZgyWqWnjDUqO
         BKmg==
X-Forwarded-Encrypted: i=1; AL+hErF35AfTJKQ5a7bSvoT1e0/QitFNGzw3kMvt/KO4VJ0TdbZ0wP9nqlRqkytjCjTjx4kFC1K2EjB34yt0Wg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8P11VnzsCDtkNbBTzy/xzh3NngwZyPZxRCDwxIA+1t9swFj4A0
	jzZAOC64O1Wxhu1/nOoS8PvOflnfvyrJYGOPuaG9AHMJFB3ScQOld38X
X-Gm-Gg: AZFdTZfjmDrqkh0cvuk/2NfB7ijYRO04s3vUDCCR2LEvIIwOCokl5kQQCDkc1ICwN2O
	glngaPvtNxsYc8UUH/HBu/u5d5JFvbqMkobMXl9VxzuTgordBkAbd/pFe7doZJEjU/i2opWFDBK
	AjGgXMxCHxxfEX3xYuffNZt7tiwFGNm0yzT+gohkHPBxhjjn5X02VOgKno6+HlPEmUaixtS52sB
	2J1ZLcVAW20x6sbn9Hc5DU2MgKixce1Wj1olZEdVsmD9Jx3E+HRgDZPaejlKo0EMgQki91IHt8F
	vn99V9wnakGGFz+0v/ogCAGHIykRkRypDt2baX627zaHPH58zeS4E8y0L+soe3MDaYeTBusUHVc
	Iy5hupfPofV7g6rS5Mx5w9OTV0pYJ+zqSyNFtRuI5qdvi2GocR+aMAin1bTBduLmu2J/0jQkRvP
	jlDdt/QOSNrHMm7MUFMDxjreWwcAunREO1teY4snLtR0GGq4iLa2N8zS9CnNyRaQxa5h/WOSSfL
	DhMa1mmq5v//klUHPYsGs3HLbcGJZxEFgINiIeZm/7+CPdODdg4771s6YLPt86jGwayHVyzGCOB
	AkPL52ZKs0MZiOM6HUBQRps5TdbOfJ5rCIj399UA4KTJ3EqKsm4a1mkARS/ExoOo9u0bF+dHqNI
	RzDft06LfAhs333Kc2xqEAw4KByyb3csDLvT2P1wR88J5MlJGZ3RNas0gQVjXu105W7wTxeSjKE
	9wL2VIJBKbsN04kMTplOc+t0y4L/bSjsVYiQTISUBeqzVgfMYbBgZ2EBeYi8l5xvJE61a7kP1dL
	RdEuknf1eVpKHmcRUcbZe/W4e00xKEmisQyBUsNFXSz1SoAI6rrhrGwqZc5H+qk
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To:
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References:
 <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20




