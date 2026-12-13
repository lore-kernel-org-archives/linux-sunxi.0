Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797201345;
	b=FauqQ011Qh8aSKuijedSzRrX3q/LAzQkoRrzmNyQ7Rb/EOyfLA5gjNH0h3NjKkV5HuHn
	 vh+/9WemidCjpiEzQkVTU/w6gRjgdoqG8U6pdDH6PiLoJ/7bjfHqr0cBPBBYcg0TtI8kb
	 Dkfi/TQphD2w0HTr4jByENaGwJUqNQR0zJ5YygJBhZpbcOA5p8yF68nNqm8H2yN5Wcnxi
	 OviWPly5Gib2S0kHebWsWqagVyVPZCtZAbMdKzlD6QfQQRx3ouhAVAG0BsdYqrUrTXnc4
	 Z2xLU2GBfGUlkYz7ncjisUY7aarH12rJPzyLNAhCcu3b9paxAwwaC489jFXsXlTqz+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
	b=vmDav4hZ95BZ+o3WX/YknHVigjqjmrE5FydK9EDKjN4yvEGd4/lSvzY7Q+2WnCP16hBp
	 dnuw1D8KihOMq9stT5srQgSTMv4F4yg6C77EBPI0QncqO0uAipxO2PVpi0/l1GNj1ZXS8
	 RLsQ40xmDsR3M5h7OdHI0Lm7DnGn8VDJLa/3QCtdyOyJ67rzb1y2TlSh2PDmxFAZomtsN
	 05Oot/ltL78I3hah+dy83Ze/m5FcEt3emPk+uOteeC0YJy/1ucgAt+x6lB70I9+oCupuj
	 KX+sLQMEvc6rFkbgL/ZuFt/5gAaFvSf9cr7UvI7SgMq0gpWKIquR87hu3VdNVjktj+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh8THi3u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6F2606A31D
	for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 22:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zh8THi3u
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67921b515a7so2843776d50.2
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 14:35:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797201344; cv=none;
        d=google.com; s=arc-20260327;
        b=BRlI1Rfw90Kkt0GgUNAnGy/ctQ3UGkScN0NEXPTR6RK5Fpk1Vlf5g98uxCJ0XMHpw3
         TruruvScubyNTjT/y0wp9dQhmE0npXzi3yFbxxgGNS0WmnNm12O0IPY1clTNEPqE5Zhy
         Wa+uL7xv5jx8zU/OpEFRtSsUj7P/vhQqrY5MdqHeBffK3LEGU9592z1ieVjD/sdIrQ2G
         w9QVgkd9RaIyGKHZiuhsrjEf56xZNWkYx3yMzRjdp4iZeGEtKmGuaj/T46Fuv3H+hIo4
         efGrETAcluw3V1/OCNY3Wixf6aBLPa3gqxBTc/lpkS6t/u7ryQ2bubINb9FvPBDuuFgX
         3mWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        fh=tk0kqCSl9+p2kizPvbWeonsttriu4vEfGabc0UQ5+hw=;
        b=kXFamKEMVVPstA6wBeCSj5cHi9O4DFgArz+Pw+SF3+bZbkfxBsZ6cfkkeURYUOVZqe
         LieDt/JyvVezpW0HaSfnx9gaqlUAvLlJ5zoy0jVpjUBJmSeRXlV2SSgfs+X5WK5TYNNR
         9CTbBTFRx5MQuZloqgJZj5gwdCkFrRBSjnZ+IcwuIetxZOkVbIE1Kl5ft7rAcrqGaYzT
         AG8AhnuWGPNjkbPNXB9E0EqnBoAToL7oXo+Eym+YBaNozS9h+Ux2IDIo58mqZG3lY8I2
         HRi56Vgcf6wCJlh6zRXpInVziJ1E2VCB2wJeBIaTG6jMZgbdx5NTeSXao+uAzdC2o6je
         fpyQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797201344; x=1797806144; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=zh8THi3uOICa7e1SWVr7hBCgeaUyuPYLb7py6Jl6nHpObCmNPRMXBpuf93zhM72WG8
         ftGkPKsYp/Mj2TY7zAeSo/s8dmp935lchOU4biQUXln+61Xx6r542mqndfzXQuPu+J/i
         GV57gN9GanlrGIWroFUjZk3zYJKtMDwYb2y0UrAWTgldhEuGSgIJ27pjG31JspbWw+tU
         zxZcLW9FRN4G4xvRfkErvC7fTWuxWmjyJPvhYzsZGz+6fkDk3oDJta9O9PYaniqHOwpE
         qVcJytlIWMqbJiFqxOnRuTqwTJ2ymYnNZI2ODsSF9gKCrt5k5X8kkx+bmFDzQIlZvV1i
         IwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797201344; x=1797806144;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=stX/spmUqKln96BHeH/rWyWSd5mB8rqJNGi6yxgA2aM=;
        b=MLvH3hvjVE1aV+eMTv+WLRAwIkSTlzb96UD1v9TkaKvia3rWqp+AbcKOk7TLKcmZ2F
         oyhqMNirMiXwBNPP7lucWswm7yaKA5ZF/VMYCFSEzOXeMTV5WI8DE9WVPk4Lk9UN9Sw0
         YPDTkYoCtmMtSeQ7txo7th/329rjkBkGg4zuMz1cKbRY1QIDpcbT+pZ22uGBH9AjiTNN
         uhtkDu8phYbYG/lHOfwIeu5bfTOJy6kO7J5xCU9T3QsJOULBKpd9jyA16XEifVcshRYE
         TkkQzsKWIyJyvUhzSBoAkUHrlpVvp5HubGWhtuGxwlqC8RBTt6+arrg0VxF+sf7bP8PU
         h7ow==
X-Forwarded-Encrypted: i=1; AL+hErHbN6H82G7HARiSJhM4jNXMbceexb+bsYzSts07rvvTOm4kBNXo1/hKCVrzqTzbHCJlQmpj5B40z57HfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG02Wv36rAqtNHmIDMd23ZXfYLtqd0Kw8LyIuIkcbGUj4rwxi3j
	yGL7+x9NC89n22/4iC3YMzur9A0Ul1xF5XdveiT/egXBWinPBhjK7Th8fwVabxWMsRZGFeLnuEx
	EdLtPSUvdx9hyWi4BxNMX2VEYrO+9nQ==
X-Gm-Gg: AZFdTZfu5ofI0rMxn7Z1Iodf+m6m3XKk7HnXL3wMvQ/ZjS8vzfQ7nogzpHU6cf+Si3o
	5htasukcG/q7bX4raUN0AkQxlZ3ObHawBPaOY2YHfwuunMyoJs6DcxW8w/dIuC/P4B0j60HXhzX
	bHLxnz9cNw2dnSU3s2xRdN0kS0/odLaO12pLf4KjHOUHUzwpFMkaDb1E3dB92Cgx15HjchNIYPo
	HThfX5UlFuuHOkNnHV+KJ9yO+CG/BVPtJpTisGz55RXvSo7SU/Lf7qlpGyZZGx14tfm1nd4OzMa
	Bst8BWTxe2NZnBNjCwUixtxXD8VgPI3uwK7WqPjKD9IPvS80W6+S7V45GDZBqT6VWanuE56QLFM
	v/IPc2hUWhtm3DIhy2vVAJypPW4sNT/p+DdD+nMnsD3e21JTFcFpZSzb6onkmHeniK4K7Z3kJ1W
	IDd+1LvsXKUvCtxqOsR0gyJmPpwpCNngkri4/F
X-Received: by 2002:a05:690e:1202:b0:67d:f1f8:f545 with SMTP id
 956f58d0204a3-68067ddf5f7mr1605764d50.42.1797201344187; Sun, 13 Dec 2026
 14:35:44 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
 <20261213-k5c-dt-v1-v4-2-9405dbdd8940@gmail.com> <sashiko-outbox-267331@kernel.org>
In-Reply-To: <sashiko-outbox-267331@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Sun, 13 Dec 2026 16:35:32 -0600
X-Gm-Features: Aa3M54rqg9SwRIGshqf-8_tXmMRuAd4fwyaRQ1HQfzW5wECJH7rVG4CZDLeNdFg
Message-ID: <CANxy8yTe4L3keBzJhgtk8sTNdpaQNJgz417Va702XdmmwuNQDw@mail.gmail.com>
Subject: Re: [PATCH v4 2/4] dt-bindings: arm: sunxi: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026 at 09:55:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does omitting an allwinner,sun50i-a100 fallback here prevent cpufreq from
> initializing on the KickPi K5C?
>
> Neither sun50i_cpufreq_match_list in drivers/cpufreq/sun50i-cpufreq-nvmem.c
> nor blocklist in drivers/cpufreq/cpufreq-dt-platdev.c lists
> allwinner,sun50i-a133; both match allwinner,sun50i-a100 instead.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
