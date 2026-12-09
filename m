Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789829;
	b=LKDsDiso1hXESWUXP5JRFjhoQ8B5XT+E4pMIaqkRsR0EYIGkPdDYnG2NEWUhUfE8S3uQ
	 Q7G6hJ2VHxQLThFMX+KRBdVZYn4MyFtmJjSWs33tvAiJOKQrHbhshEAAIoE5UKh15EAcb
	 Bz61NbXPSUk79SSKc8BA6hzO9d7Ub5nrH/n7tIbt+GAA9U5PdCOnrfTyWDUIOhrYliBCq
	 tj8KOayugFUlN02MPuMvmi8LYNJ0/26CeSwH+8LuwGov4h5Dqorl5+sjvTHMSOw5yonRf
	 Dcbnon/opdg6+M113AMMg59KQboz7rZS2ZPoSxE/aXNAyX1g82AI8LtP6qSk6FbU7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
	b=ITMVgAVsLrR1y8b3u81WMCdsFPRKTuA1Lnaum/DRj3ZwG/wUuMjugEBWErk3v3MJBQ1T
	 0Arf2I9GI0S8PtgztXXaanW0C70+nn6UmUvXCOR1NLTc57QZ2GUssvfZ2ti/ysPuez/gK
	 /cYZqax8TAKyO/BqRFh4ZrwzLy27fa2Fse3GqDQKjEx2jXxVV9Fviwqlg6Gl9cXHgyXac
	 CrMct78AKJ9ZWsLHUKefPo8/26O3z/iO8CG5JplLYxFTrWtJ+np1EQwsEtFwRTdYzfrK8
	 Pc7LvirO81nQe+HbhMs86Lw1kHjUFjdYF7pBPAk9r7MCY0CfKwfSg4nEnc/ZObM+OdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cgjcftst;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692DF606A320
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 04:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692DF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cgjcftst
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92179251e32so10927696d6.1
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 20:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796789828; x=1797394628; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=cgjcftstLnet2KhtcCxb09uNeDKOkb/TastdP90buU6Bw9N09PtEgb178vxe4KUoHX
         w/TwDNHcgZQHwqGnJ/2haF35umeO1wgtCCeG34L5IBTXawIvWEs96guDyBcXnhgPcQkJ
         9jCZTCLfIzx+/TOUAcJH0sMlRilDFmp3DsCKrgXMhayrbF6rkiGq/SZLjeh+jYIdrSY+
         8VuUe2cuwH3J5OoASQRm0RolduNThLO21AUScVNATCoh1SDf9+sGI0rcaMYHp/t8N6eO
         FSVdsguOTbzLSnVB4+Tj8lmiXHncc9kmE0NsnUGmwgZLrush/YMtmz223FU5eZthvILS
         CmkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789828; x=1797394628;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYjxVQs685iJfwEqgW2xGTSTMUudyIj4acZvQpzaLMI=;
        b=aWeSz6Q8N90TUjIG9XwoRYgNbp9dcWCOXOudIHYLw1pIj5MQIKCOyH2ufQlkAfGvuo
         wyPc+0lSOEjrCm3iezK89rQjZText71ZRQiSlTTWH9PFVsOBmSpqCvGg0VwwxNAm8L+B
         FpJHVzAc5KXH7Q99O7W1FIZ1KQ76TKxlzfbwS3VWlDcE3D8G15yGFTrJsztnxswgynzh
         4e5jI0EQqjtDSMvgNb7i52TUttZe1KuO9aaxb7Hbj1EfVKjolqx4gTdH8zsKqcDMxSXN
         2WXT4rdhAyZkk2TX7mvDNVNEd4t8Li7rQMnsnPW4wBNR3P6j1bNm5h/ojmuxPUkSsFwE
         lF+A==
X-Forwarded-Encrypted: i=1; AL+hErE39g7FrN5UBLD2JWxwycFDjX6blrapMWo+ofCKajIujMIa+mk6uzL/Sbk9ya4iYIDxgM+DcIErjL1qoA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+EmxnGx7OQYwk9gMBLqz/Q3zQU/afaMbvG/vdY5bQbpONaMj+i
	WuATMuOWcmyCEhyrjCGe97ZzsoSu2DV1oFyFhJcxp2tDtS+nQwiCKKSDv1r/5o4vmv5E+afi7FW
	dr24IyiY/Xw==
X-Received: from qtbq23-n1.prod.google.com ([2002:a05:622b:117:10b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1211:b0:55d:3198:255e
 with SMTP id d75a77b69052e-55e7d9119f6mr18348421cf.8.1796789828160; Tue, 08
 Dec 2026 20:17:08 -0800 (PST)
Date: Tue, 08 Dec 2026 23:17:07 -0500
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130013002.3513695-1-alastair@d-silva.org>
Message-ID: <willemb.e6f72de7df25@google.com>
Subject: Re: [PATCH v2 0/7] net: stmmac: dwmac-sun55i: Enable Orange Pi 4 Pro
 GMAC0 Ethernet
From: Willem de Bruijn <willemb@google.com>
To: "Alastair D'Silva" <alastair@d-silva.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Richard Cochran <richardcochran@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
	"Alastair D'Silva" <alastair@d-silva.org>
Content-Type: text/plain; charset="utf-8"

Alastair D'Silva wrote:
> This series enables Gigabit Ethernet (GMAC0) on the Allwinner A733
> Xunlong Orange Pi 4 Pro board on top of linux-next/master and BayLibre's
> A733 GMAC210 series.
> 
> The goal is working 1000BASE-T RGMII Ethernet with mainline drivers and
> bindings. Tested on the Orange Pi 4 Pro with a YT8531 PHY (DHCP, ping,
> and iperf3 at 1Gbps/Full).

Please rebase and resubmit with target net-next.

Without that patchwork could not run its tests. 
