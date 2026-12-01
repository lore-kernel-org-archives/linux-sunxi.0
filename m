Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146696;
	b=Hxy4KJSkq4ZlYJRHuW/QvafYdOxXV7qB8kaATkefOBireDNs+Hfm3hDy7d867W4l9FBY
	 HB9kceeiSJ1WW+H8Sl8rNhYGnywNwBcEoUw6uQm3G9D9HjcWsBuDxIapIO95VPq+Za6CC
	 PcRhMNCRSEB45pjboz2Ttkhob96XuXPKnXaL7vydpNRAJlquRAQ4NGBYUUsLUze0Xl5nF
	 ajyz3KpM5QP6OL5bFGbCNTP+ekziK9jGEW5JMHlrQFrzsNtLFWLmuGVqZwcyVL6RAF+CU
	 QxB4Ghyz0jxOPwlqQ4d/K+eM29E0QdRPalTUPCCDHze7/U84yYmcevkVEPc9qZD7JYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
	b=S3+KHseRF/XVEV8PZXMNPb3b/NeufvbvrZ/q4zFWP9+mnLUkamKDo+6O0dds57A8HnE8
	 aH50Kqc1Bb9vXu9PnxTb216I1UVv8L7RsiljtQjn5jpOY6kFicDon2jFOzCERo+Xqsh8E
	 3i6tr+J1Ab8BRtABsX+akitWYLC7d2Pp+G7qY+T2a0X6nOnqn7M6ydwFjnJt153bvJggq
	 1FtpjHEli0WFN+lMHhIi1AKbOCv4ktTh5f3NfyNCaCj55BoNwZ7nvtzLN6pSypydwN3yk
	 2Cbyag3eLfN+wi2vshQyMLAzpgppRKma9XVuaidSTU6+f2FOgjjCDZlYIWPpmRDIY3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKN1VWj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A163E606A322
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A163E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGKN1VWj
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1116157e87.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=aC6Io/s+jvJRFl2ogluZm9tayzaGo4DHvh0fwEytHrZPR6MF8ZUYYwA9h8e+Sg+/im
         me0uhP+Ky8DCJYJaAlDfoZxQM3VVkmQ6+QhETE340md40dFs3n2xJXvJISpWLkKcOQxQ
         czMA5pn9tJWRkwrP2UykcAJ8AMfvbA6SOSmAn4gkj+02Krk1D5bAxGmtWxuBmC9s9XZf
         gtaCpcdKKuw0S9/DDeM2+BKdFT4zOUT4oZyjwL+6NjYazWWGs53wEkqvTB00WXYnbg0w
         GdcskoU2bJzbBzqpoiXtWO1XvidocKFkKVBKkerEC8h75FB615p+F2sLjfSJQ4URLXum
         4OIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=3+Dmu42RryJ9/uMnVXfN3eC3K0MVGpkTZ5aBMRGhuq4=;
        b=rxyQS2WdoesKNDwpOfULQvDepdE4xjcoAnDjpXvpn9z1jJebmF5W8Crj1qxa1kRq1y
         MHaTVzchwxBpnSL8ipd84jz67h5d2dINQghXVEbFZiDiLtPhjwAu5hTW4YHfLZgVL0wj
         RYvkBiOiDMo2UNOrwnDVJORa4Av4/cNGW2ERMVPhf+U5UkUGYZNljqp230zkLFI7uGyn
         Eu+4AjpJnvgd8BRfqC4IKROSEh4SuCylGNXFHH/UugQ3NVXfnf7xtF9fMjcb/h68m1WZ
         D08q7aMcQphKoAGunyzruFTASqpNV5HuoN2MDRvrOgbStQs8rcZoZCjQEW6cBfesd3Id
         SeFw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=PGKN1VWjUq88YFf8BuOPKdqlk5ULaPgSOs9cZ9h1reWaYwl136ET6VArhRWpwFgpFN
         V/gdUobLEU5kluGZNEZ4KoWpzrmQm81MkyG/2uAoIZIXhLZjjjEHwNEKe2UMiigVa7YJ
         vHwUPZu0rPchz2K2ZlQn7WEVPWHcG7CDn6gYEDIxOr5W3h/yEc619QyX2tGI9+PHa6Dv
         E14/tftr4MKhiZHy39OY7u/FiOlmqC33ubObo48baDC+fAZ308kfFHx7E1DM1WEIPSGZ
         sip1vrPAYSLdjnezVqPDSEElX2cGKjZ+1/ZDxG3C2uDG4nRhZaflvHIguR4Ixg2prgJh
         MGCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=Cip9pIgQKcVnslwqzqGfqPT2GfIcE+iE/UyxEV/FzlmfEz9U+WUMyUVT6syVQjGRp5
         QGWzOljCopvqt/av/wEe0YEgWEDmfjUvOAA8Qw/wWrSxjNHyo8b5+HGg61o1Dm4rbJn9
         0VElJlD7EavXyOhPevCFVQF/CldXNKqKK7UljlDoQGcj7F23DYL8LEvaRRwBjVIP01Ks
         Lgxhxr15C4uaw+uqSs+ciJffrbkrnvrwiLfOT3It3pWgiOVthf7r+DRvjk/pKrVXbowQ
         Fphu/kBuln2i+5EedWy1ODEYjfsUCXCTRsFrMedZlb2qNqOhPKVI1yMOmGinI1MofT5a
         J4GA==
X-Forwarded-Encrypted: i=1; AL+hErEuEPgskv82gxHmMrgxGiJ2cA1KaNNMigBRzzihIY3oWkftVHxuCfmJwmo5hmXUKphB6Gf7WK7Wpja4cw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Dk3PbdDKfRF0FZuGYYR2wyFcrDuWvaxBA6aX3DxH70FUmlzrL
	PSshfeUhIkT/1B7OnswtnYseW9OfVvW/NiBSII28GCTuffaTQQnBa1UAbbI7KCNmNYeURquHphA
	x26cSRFPF2AWKn6xjyQ3B45kUBhOszxQ=
X-Gm-Gg: AZFdTZdf3YJsvUiJWu2XtKiV8VSYDFGGdm+n/E1cAJtNijLbAqV7kWYpXpMZODCWom1
	5pn+7gVQRS97JameLkgXkqG6PBGfMTgZQd4EiQoGelPIlXuQlhSZMHtn5iuOFxhkJfP/B83AP+a
	DdRa6ox5GOOxjfTJS85XGKUwbjo8SnZIrQKtS7focsy+VtC2MWInpAy44K9IfU2+aErtrDil7zs
	aSM83plDtOUz7m4asVoJgt64bwuyS9cN9IZ0//Q+KISCb7a0uLSFDoQvrn72mtQE7nTrV0UVpyU
	rmu0lBHOHZqJ0fIcaLp9wDlbxyw+d9/UhN/tovEEuCRxljZvGKZxbHERmHfAgN9TNTF6LhkoC6M
	sHaa66GliF5t5CNjQQqhoGtBqyMNX+yKeK0XCUB21NtVQfNBmjmU09qDE8KwJeDpPcdHwiNs=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun
