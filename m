Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496793;
	b=uE/Zpd9You9hO/WWJ37j2FCThiGQ5aoXLEACwCAuyKH3cS/E754CpOAQVkoqFZL7fovm
	 1cuc7RIOkj6jBizNizGyX3WeNRrL9xLyPzKP0tMYWaWdJI30+tXGGJ4eiUiKbGspxQ629
	 /+zmZcIRwcQNYtc5MU415PwmtR2GDgQpkJhpB2qH448HTnXzRIhclSWsy0Oi9YS+aO3A2
	 bJcGKzgZroKDp85OTRJM4cAFbO2G53BfhE1Hs2riHQvdBKyDLNzYykzzYAkDOfPuRvJIT
	 YZlh9Xgztzuep9pfCW1lfbWW7kp5gJsZ9s00gM9pa2NjjxAIOZrzJ9QyI2MGvKUy/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
	b=Ek1q9Bi4ZiKbfBl+UbTaboi6chzTROrqrnYJqYFSVSs3XME857/45xNuPqfejAM4nyED
	 4z8oFWgXUXUHqbmNhWKvANx+8G8M/0nvRk1JIgqC1xBS5YzysgPHLS8v4jc0bgeVkTGPc
	 VpstczMoI9P4IZoik4ZbJeZ4VMrP9dyoAo3Ddu2+ELTosaaQE6KV5//jHRoqdjYHCdlAj
	 XvbbGlGPF9rXz3gBN3mO6wpYUpV8EU0L/6jYIvNNxPdZn2VjltkEe6SJz/TuMmE2cfW7B
	 yZcFq3FkD+C1PrH/HBB59LQq92K8PK4zAUkTB+CdpqaXiXXRGRYCgvjS3xTLB9GhJ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KgeAulfQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9FD606A6AB
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9FD606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KgeAulfQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so3252785e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496784; x=1798101584; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=KgeAulfQG0d0JcdJrzMzana2mo3QJu7ZYPrPVcoN0n30qfMS1oIGlnfZ4djGYkmQuE
         Cene9Y4Sd7OewCUrhnJDoMM7sHfGZ79H0iSAl2bE/DsLLkCtBMB7ds7DJ9AoXhT4Wrny
         H0enuZ5HfxI+xB+S+LJ0SVTqjmiDC8iVoyMzS2OkSgZtlFZFUHEyXJLSQMSAGUlhKXVw
         IEXn2I+85L+qN6lobz/8/viHc2mb6UUVhxZKxN3lDhKOJS4IN+kQKrOUIiAOR24u0za5
         IXc4KJ/iUnh/ac6sLYCAcro5JZxKyF7kqrU4d/SSOhMKEWxcG/WKe0Xgy+OsPKmU9MvM
         +Q5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496784; x=1798101584;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTVEp3k7zC7lq1NHo1ktrl07AORi4/fe78vZp89DMTs=;
        b=EBIo3pVCRJTNMN1QBeYhq0w86QxP49UCo/MfsIs37F+U7fB/tuTrC5icokycb4QH3u
         Mo+pS+txLBtVBoWJUZboHM/sfrW7NymD3uieSDnSkiftF2TKVHuQEhL7w7rANsgfAi5o
         5veRaMFJRu5zy0yfsLgbDNU2AS1TpvjUNnH5dXJam7hf3uHk+nZVHMhD53FXnbNU5nre
         7I6KSMtyg6v8ROWdey1q28M0ppshdcjmcI4GBe4oj2xKX/Hh9ID1uk2XKgLHDUXFhQRt
         5SLaSemkT7x+2nM3bdIo+69VurswipG86H9HkI7bYF4FrT6koUoeyqqEYdrs+kYTbijk
         OxHQ==
X-Forwarded-Encrypted: i=1; AL+hErEc4jCG4XKyS2SIWVulVySrvPR06Xo63z3t2eG5ZaQXJaKHbnnswg+1YJ7OFo9V/B+8eILi9422v+0O4g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFtAvcZJi+bBmUSYp0vpsocFZKMVguOXEgcg0EFQVkRJFOpYYiJ
	bsZzahLATOSAFeldgSFX4cq2NfS3V6o4/N7VzKwt7jFsq3tMLX99Ay7iG0RYfAp9egw=
X-Gm-Gg: AZFdTZcEzwZYeOyBjjC8DTZ+iyxUKYEK/hKVRolNrn0w3LmIK/4lEw1e9D4QY2YYM0/
	5nKE2KFp7tcnu/aanjtdqtjKX9dvM/AjtrvC7c7WvBFjpH3eQnTdh9ZALycQd13iTVK0hvDUzjI
	4WIRiqXqT3m3sbDriL6sPpn0h/zUxxzlmDaJKbxBf96A6JRNO/XqYEpHplhpPxOyldUmVp95seT
	oaZfNDVSDgvl2elGMrJOYh+/1+i8axB4Z7D0Iaqt736QMCDRFRxIDbzwFVW/eRMOK3rujBr7s2g
	aCCe9op1VKLGfNPKJ2c6OMNvebRRmaZse7i2dmq2dcitAjdlFHihDAEaRYR/LMWeBPQeqL+gOnH
	5JjOGHtsBLHffJ3HrcStIXqpR5vYg5bIjNw4cb2WFQFR1Rd7r9GzcZQ9UdzGmhpDBEovSgyxVhC
	9H9D0yknVWzJcGijfrO6DmfnErn5DSrVEvOFnD4U72uJEnVxEcfb2aiP1hZnk4GRoJnUM9NTn+s
	rkqDrnsvZNV/Yz3SPwEX6km4zDdzvl9jAENoHapegGN3p0rHOWlfz4MYladnTDA2W9XsMunL5Ze
	mLg+qABRWAFfjdBjMgw6dhtXVf+k8PhMdR50VyoXmYd9JCG6r6OPcBrlwJrpD8aTLpVuy4XSz2N
	nqHrJIk/F4KnoR8t71U6djXcXKvizBg==
X-Received: by 2002:a05:600c:4e54:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bd9e0bbae2mr18213825e9.16.1797496783385;
        Thu, 17 Dec 2026 00:39:43 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm73472345e9.5.2026.12.17.00.39.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:42 -0800 (PST)
Message-ID: <4a019e11-3a72-4af7-b94e-9569b87afc90@linaro.org>
Date: Thu, 17 Dec 2026 09:39:40 +0100
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 01/11] drm/bridge: anx6345: set the panel orientation
 on the connector
To: dmitry.baryshkov@oss.qualcomm.com, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Stefan Agner <stefan@agner.ch>,
 Alison Wang <alison.wang@nxp.com>, Paul Kocialkowski <paulk@sys-base.io>,
 Yannick Fertre <yannick.fertre@foss.st.com>,
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, Ondrej Jirman <megi@xff.cz>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Igor Reznichenko <igor@reznichenko.net>, Michael Walle <mwalle@kernel.org>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Jagan Teki <jagan@edgeble.ai>, Jianhua Lu <lujianhua000@gmail.com>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>,
 Purism Kernel Team <kernel@puri.sm>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev,
 linux-tegra@vger.kernel.org, Romain TISSERAND <romain.tisserand@gmail.com>
References: <20261216-drm-panel-orientation-v2-0-10f900a0d5c8@oss.qualcomm.com>
 <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261216-drm-panel-orientation-v2-1-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel is used directly, without the panel bridge, so nothing sets
> its orientation on the connector apart from the workaround in the
> get_modes() of some panel drivers, which runs too late.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/bridge/analogix/analogix-anx6345.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> index 0cff9ff0265a..9baa1c446f59 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix-anx6345.c
> @@ -525,6 +525,13 @@ static int anx6345_bridge_attach(struct drm_bridge *bridge,
>   
>   	anx6345->connector.polled = DRM_CONNECTOR_POLL_HPD;
>   
> +	err = drm_connector_set_orientation_from_panel(&anx6345->connector,
> +						       anx6345->panel);
> +	if (err) {
> +		DRM_ERROR("Failed to set panel orientation: %d\n", err);
> +		goto connector_cleanup;
> +	}
> +
>   	err = drm_connector_attach_encoder(&anx6345->connector,
>   					   encoder);
>   	if (err) {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
