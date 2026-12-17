Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496766;
	b=T1rAEBfY6cdgAWh9Z/jyHknDKSrU3YfUQoWJXQNDWPnSOtMUUofFiiPi3ZJqYYHMEiqu
	 wK170uqpTbHGTLhPrrJLIw54Hb/x7QQtteFPH9I3MNp7eyuAX+Tew+nJOx3brnvxPV2Mc
	 f1qxGtt/x1kvWgP0hy4SgP/GueUtw8skeeQrkJ+M5DkrVX97J6KnKD6ScAMq+fpsbfJoq
	 QXhFzAzd9dR642MufTmNCUDq/TyD1xvrb6Nue1XrKUBqTbXDvfp1AbSjeZyVDg8rfUWZg
	 o6+rrFELprJDzNMI45wT94gDWjm0EgaQv2ChdjhTyK/1twC/FCSp1Y27qJixR7i7GlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
	b=ugsI/+zX9oGBDoupXGo2txNnzaKobYYovav8XzsgDlbTjKAPpBI0c/LZVdynhSFAv29H
	 70bNG5roNgZ8gKtg+6ee3vrSfyf2PodiwxLVsts6RDIeiaAg+EgtCNgzW/hcmbS6JosfZ
	 OVyrgZ/1sk/4IKtO73LOioIlA3e+IIg+m3IRHMrT1YFWh0cpwDGD+14fDzM/VP2Lhg+Ap
	 rBgmVe0s5yPXyBD9bFh0aliLb3bqs5fxp9es6SljHjGF0efpkylyjmZtH8TSxF22fy4BT
	 MOTXtRoFCk9urqwyu3qsBAFPePIeIx7zg6kOLPkXFcE6XZVHdaTJGLtH5cMYV+iVHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nRwLL5L6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F51E606A6A9
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F51E606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nRwLL5L6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so280344f8f.0
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797496762; x=1798101562; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=nRwLL5L6G/Gd6qc8OyVStTgVFoLdsb7ZDSQfLgCjQVXc7Jz2Ek0UFCp1xdih/R0eeG
         6QQLJHa6lm3A03MT6Am8S5d7VPyqcvHoxpOMxbyRnEOw6+Ksi/Ju+ixr1Y4SHou9B3tf
         b+jyontWQ2YRI1Na0P5YpTDPjPNYlXGoPblebF1aMwKpsTSSDqO9NBtsz7C228ok/oKn
         NLldORcYftulRM8kRiPjhCM9f3PfJfHhsGJQMVlg1ASbCDXth5HTD/1sDFI6kV3EKGnQ
         aeQBErz5iKdPqK/kpbs0KCtRPwsI5XBDMXSByUNp2qWUPet458zxxKCLRmvuz+iKN4uS
         6sJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496762; x=1798101562;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wzTMJGJYxwkoIdVRXtLL/YYIwjqwyHGUonNPjPAB5Cs=;
        b=puDG0pXT78M0ffb4hpNdey7mghq4VEvBlCi3IHNPVPNoOQ0/N9I6XkOsbe6YnuGNVO
         K2wApVRchuQBg/Gklnex/cHzM0of/H4LYCC3isjFhefHRA7ALzXQbbJ3wi9alSqTT22t
         EU8NmaDU9iYkYMUava2jsEeiiNg9pj+DypfJmBD8tSEM1y2SaKN1nWm9OTKYtbCyTa4W
         glnEeQmaBnungd0GXNkfiDK1xvWBqvfavvdxrvAKinCNMNFhj8IxMxk75MeW6KprItIh
         3MpUXlsPzk9dA1FS3iiSV/zDRswhJkmWA+39bACs8yiDm6UfvcOSUDkKTWBY2K8z9Lg2
         lNlQ==
X-Forwarded-Encrypted: i=1; AL+hErHxN1QmKOBPtkAQ3fBluqVronndDYHKpaS3+qW+avnrKjW8fWKbrnMCQcml6DFJNVXWqjJ7sFGXv2nlJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF67tFwUbgvnymTBlsNp8H3A2+WnBAUOXJnEz0oaVNSVkUD+K01
	/3uyi7e7Xkstow8TwWH5HGKiBle6ymdk9uRKhqJ2JLdCSDN7loj0+5GHwIpkZtrAXpk=
X-Gm-Gg: AZFdTZfXhTaRD5X5O8D9JyLhhbvhZifMGEsW0Mbw16JmtgmyfVnklCxWe/GCX76AAtm
	fY6IkkiiXQBOurNs4rKoLYVYBMX/rTLgTFNJgYLBudt/uC8MroyStGYAduzwLpT9wrowsaI4MGZ
	Q9QrswZTFelTsOh7arNQtg3Y3wycC+WtMlfkna3rCFSFL9qNXqEBBPw3+OzYZ6emSYTBe6lCh9+
	gTZjqzUKUJfcWtSYZaqnfuNiOJTA5mZ5MSOnJViw3Le7ZA0yipljf5cH14bUDZ2QT4uIlAAuVtA
	4B2tXWLLovOZlxvKrQSu7k9mI0uuVY+dY4MbLLxdxJftMv164ec1YPpRQTBTnxlcgPfp9MxwjrW
	q9wwtAZ+trETLZW/Tf0HMI8y2gxlOkUB4zIwH/zYef7iwATSYyrCcEdUV3MiRygIPzkF9+GPyJn
	3ru0BL+/gDH3jnjgwpJHzbYpT9721MCgrFsKXzIXo5Tx0pu+9JUgrhj0/qqo8Fmgd/74yTE2fBi
	6+d48raiE+avmC229BjzuSBev0FcT2JMzyfk+o5j68VneKCieMITnwNRrrwUNN4JqQGig+Lw0YS
	jFJ+hZSTFpoDcrJH2PhSG+rmSlnLaua+UOkEAp30RmOHDBgaO/asmc0lLQNuls/Xnmxe9PrjpDb
	C3tn5z23jB7W/pO89ys/WIIw9eu3QhA==
X-Received: by 2002:a05:600c:4e50:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bd9e0fc6dcmr20290535e9.35.1797496761773;
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm200497265e9.9.2026.12.17.00.39.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:39:21 -0800 (PST)
Message-ID: <f753d73a-159c-4960-b5b1-49c9e1c32af0@linaro.org>
Date: Thu, 17 Dec 2026 09:39:19 +0100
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
Subject: Re: [PATCH v2 10/11] drm/panel: use the orientation from the panel
 core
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
 <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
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
In-Reply-To: <20261216-drm-panel-orientation-v2-10-10f900a0d5c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 15:47, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The panel core handles the "rotation" property now, so the drivers' own
> copies are redundant.
> 
> ili9881c keeps overriding the value for the 180 degree rotation, the
> panel performs that one in the hardware. The -ENODEV exemption in
> renesas-r63419 was dead code, drm_of_get_panel_orientation() never
> returns that.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/panel/panel-anbernic-td4310.c       | 14 --------------
>   .../gpu/drm/panel/panel-boe-th101mb31ig002-28a.c    | 19 -------------------
>   drivers/gpu/drm/panel/panel-boe-tv101wum-nl6.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipone-icna35xx.c      | 16 ----------------
>   drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c   | 16 ----------------
>   drivers/gpu/drm/panel/panel-edp.c                   | 16 ----------------
>   drivers/gpu/drm/panel/panel-elida-kd35t133.c        | 16 ----------------
>   drivers/gpu/drm/panel/panel-focaltech-ota7290b.c    | 17 -----------------
>   drivers/gpu/drm/panel/panel-himax-hx83102.c         | 14 --------------
>   drivers/gpu/drm/panel/panel-himax-hx8394.c          | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili7836a.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9488.c        | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9806e-dsi.c   | 14 --------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9881c.c       | 21 ++-------------------
>   drivers/gpu/drm/panel/panel-ilitek-ili9882t.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c    | 13 -------------
>   drivers/gpu/drm/panel/panel-lvds.c                  | 15 ---------------
>   drivers/gpu/drm/panel/panel-novatek-nt36523.c       | 16 ----------------
>   drivers/gpu/drm/panel/panel-novatek-nt36850.c       | 15 ---------------
>   drivers/gpu/drm/panel/panel-renesas-r63419.c        | 17 -----------------
>   drivers/gpu/drm/panel/panel-simple.c                | 15 ---------------
>   drivers/gpu/drm/panel/panel-sitronix-st7701.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7703.c       | 14 --------------
>   drivers/gpu/drm/panel/panel-sitronix-st7789v.c      | 14 --------------
>   drivers/gpu/drm/panel/panel-visionox-vtdr6130.c     | 16 ----------------
>   25 files changed, 2 insertions(+), 388 deletions(-)
> 
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
