Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508383;
	b=d2zlMPgTohAP7+u+CVuY589lE+1e3qoTNA+R78D9xxYR8Wqkhz92rE/937c2I34iTzz9
	 +/VntE9e7VuEizq//TE/nxamvvGOTzEadOHZnhK9nVzFJ0ah70AqSAMGwjOuB3VSIpYKy
	 +xBIC054PQQpEzSakVhlrVpCnizUp7iiVl2RP9z7zHjAgUnZwJyzgzeUT0IbkTT8qapw/
	 CpgicKxybgvz24SR4yRsSBO2f4PP/UO3XLitO/JoZRhugCdF54gz21EKWmINnmOc3A6B4
	 B6kllbps0x6/uIswzYu/jY4KXkentvQjeHJq+LnwIXwRs28uYVr1LLcuITPuttSSSdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508383;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	b=UgfY9tS075uiYaJQJdVC42q+Pq3ZUncwsl289QxKELyoxQyfPCNS+Hnw5Rosot843JgC
	 37TaDnatHA60s9iJ8rfnSUbCw5LkKfOMbsNIOdrQ+DHixAg6HyDeIq8DkJKJtaD/xMsTo
	 z6UkISBIv1+jsA8FZlDxaFqiDyopRQwGyz5vTawLQtzPRomVNXX/BWS3Rus6Z1xLaJAuJ
	 7DbgVU2rdsDD3dM5fp10Xv+mUcPBKfxeZqM3T10FVrKXsLpR4XEdihK+4ySKTJVr6/BmI
	 PUJsWRqIb1I6P91Eioq6HqcQeLQlS8RcDn6BG9l9D9qJER8oSzGzFaC5xRzqqdAHYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1636A606A32F
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 22:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88471F00936
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 22:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508382;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHw0ghzP/4w0wmBZ2r3Qx+P+QNVGfppv6w+n+EZAqZsqKJrhwrmD43NEryHK4l9Za
	 kIU+vaExKMFfdQh3AFxi0gBuVROmoVqUM0X6K+2XS1N4SyjxmZCWh0Xn57VbgyrXX0
	 zGxaIFkjN420SwjKPqHT5xflfHD+lnpmWuSb85VNmczaBD38p9/nyJJXHv/IT4Cmex
	 nlS2tBtV3vDdTbeT7yHLJd04eZsvj+2DssRItEggWfe0btamd+uXytc9PgeDw/7E4u
	 ysc8KZYFc/SNmTUQIgPNr/NBkEtXydQFUMCYwqG3xORYzqfmJYPnOSWEyoFj2T/6V6
	 pJkr9Nssvb8xg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c37d986d43so1296857e87.0
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 14:06:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGXNaitCr8JOx7rcQ8svaCTqVHz9MAqM0QezK+t9Q0pEM4Crox6442kWAgaD6zp+UtscphctnpPSFcsrg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUR2Q0S+VWPaIdfRjvXtC4H/FI49K6Qnfqq6E7xMMA6kmaB3Xh
	W22bC6PltU9IseE8P3alftpxaRKwAgr8+dGcowkPEnIVKk6oYSSiFzdGAxlm8r8ZltNt1F5u7u0
	76kQn8ubhO0njap8igiWCvt162jhuJoQ=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c38619f285mr1492914e87.57.1796508381673; Sat, 05 Dec 2026
 14:06:21 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
In-Reply-To: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:06:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
X-Gm-Features: Aa3M54oJ6_LEC7C9-qat3qlR65p2dOthUnF3a73Nw_zzFl2ZX3vaGSR74ZUGKrk
Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: sunxi: add support for the Allwinner V861
To: gaohan@iscas.ac.cn
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Han Gao <rabenda.cn@gmail.com>, Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:41=E2=80=AFPM Han Gao via B4 Relay
<devnull+gaohan.iscas.ac.cn@kernel.org> wrote:

> Add the pin controller bindings and drivers for the Allwinner V861.

Patches applied!

Yours,
Linus Walleij
