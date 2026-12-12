Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797037001;
	b=go5fR5sHzUEGQ9qEH3+gr7eqaUg0H+Vb3ALbgPy+AXr9kB3Utj4gdwuPpLeDqSsL3SiR
	 r/aPI+l7ydLE0owhh1FrRXnJ6hat1ueGPbiDW09X/BwsyD4YZGmGidre9gFr0C8W8z7ZU
	 ql7pAwrZbnkubq23fSky7Peu2Jj+pW16od8Nvj9IQ4mx0UfkVYzgVOLEjG/Bfa2GIfXke
	 kylyFlbqhJU9yNX5+8sqEYn1YP6kSGB6o9afsKtCXQrAJ7rtH1DjFFZcok/Rw4PFukN+R
	 LQSeNYx4s+sa/s0zAJ/b07/cApqccfUjjmUNwyHCu3+d0lgP8oIKIBBNO8e9+BPjstw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
	b=Yd2Hvx/wcZPntG1FTbypzSeYMz8buvmDa0mBzz+PdG7QRz2EmXf6jSq1NLoGOg/IPZk1
	 r0++FI/vk9xafr6OS6wHZQJQLZBPVZnfJklpQRJR2mLJOb8N4CgjGkbgQ6nlcCd5idsGB
	 jP+uBirkmuaXSug7BMHR2p52XMOebdjqlCZApNxMNsPjRM0DDcXPHfnOJU+thhJjIp9ar
	 1lof63aaGsRWZCTk5G75r2A9PsIcYIozePHRnhgcsm8/CCcTaz0e/FNQbcnMjz7r4vvxV
	 8pF6DLBU+M47YL5zSr8kmJL8V0tL3JwcCBUS9yw+P6/aRaOu6whADxad4Owje5ODO0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRIG7mmV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD458606A329
	for <linux-sunxi@lists.linux.dev>; Sat, 12 Dec 2026 00:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD458606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRIG7mmV
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67583c777abso1458803d50.1
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 16:56:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037000; cv=none;
        d=google.com; s=arc-20260327;
        b=TI4lCAbUki3unAP+fa8f4qoKTw1NhVTK+K73C0SZtc+Kin4+NwL9iB++FK/LBHzrcb
         /bXgRfX9yR8Tdr5FHLzRLKm0qbTiHMtWnMAXfwasVYsWhRl1rVTdmjmBVF70uoocn8VR
         GM/ZEH65n3+R2j8LghbWppJMjOBzfl5UCoP4EDMt9CD2Eh8ngAVGOW2TN9UO1naiJ0jG
         tJhEKvbH71xcU7NmuvbxnSnNCMIt40POFOdHgxU/92tcwjR1KoEvQQ8EADl8d7GfNGyh
         DWXoTpluD9U2PADTIigdS5C163Ay4mThH4Srob8XqmWaURPTGSCbtpfJ0mUTr+e69aJk
         lTiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        fh=I0MlUxR1NpJI/v/Xq6t/sTcXkqEHOHdXL1/7ryTSfvM=;
        b=SGggp/YeNaNaOY3XfxILNC64h3Le5Uid8w7erQWKCJcMNQqYYySqtFS6jeaEgSVbJa
         O/TlYFQPoa7kgl0yQuaDXJ2wFPymX7ZQhNkE+506MAjnBdLoklog331SYBwbSUpfSvXf
         TgCggtdAmFH3JdeFcx/lL7oXp6s6NomFwnpNst3+D6Xa+RJScREie7umN/zyMvScvIyO
         AFzZ8W1hUObQm8kfvw0/hhA4HHX0kkwxyQWZp1kLKKJJBhNZo7u1tcsC+Uta/ivys9M4
         R13gyQHsvF6ZpIlvay3iDe81BHe2iX+da/uyr4nKAGFmvmV207yKXKrlvEQE2PZZNdeO
         UiLg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037000; x=1797641800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=mRIG7mmV6aonm9TQmsqf7shxFxeigZ9DRs5sAF2ScOPdp7dJL3aGDkHEKWscYyaQZg
         txKYqaUEURJycmFanedOPcNCNVPoEQDfyno2oi9PVM3wpLWyoWkzb3zx6ySwcP6s8DRP
         jLNCYPzWIV2V6gcXaVRGITnm/Ntbj4kXW91hnotN05sgohXQceMgrIUnMqLtSWCOH5hp
         /golqkCz2JBJDqDOvB1+G/JauEW0eS9chJxb5WJRHUC76jdoUtBmUgPAvIrHQZduJcbs
         cJFBqDfXzFo4bS5qn+G9nyXEWITboxdLV4XU2k3mcpJRqCfv/k1GqKMV59oScb1+XGYE
         3lTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037000; x=1797641800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=h2/E6bLBm9PUndIeuNCeEuj+a460dK5fxxpEDAFhRxlHzvD3mD8VV+WjBIr/seJiiz
         emjI9JMcsj83ztlLaLft7rN3G4Qm+56xNufkwJ8IP5l1ybgZf7644r8rrl+cNWgFchv4
         hA6R65Dt8YsVdi9eK5F7lxQaTxxCVAlIsDfNF/aJ9HDzMhTFZ1SwqOgOycZjuXpKGN/m
         p7RXCWUP2oFkjvpMaanObRelDnB/SSaHZ8VUwtxiG4Bi1oGV84pBDMLJz2sShhOnZ1SS
         1v9zotQG8MuuiJse/1E/1//nsCWIhU7yGkNT5qSDcxKmXxKST6gYFVjWk/p2ed40nw+v
         mjJg==
X-Forwarded-Encrypted: i=1; AL+hErGaw0fpjr+ul4IA+448n/0T8r2ZwXOjEjl314L/deXuTIjES57A4SduNl+J7kLyx9k7XplqTRZhBodo0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEAU2UrG/yO7uBUYeTvtx+3z8spKG/F1ru/q91mW/O9TrzvjKtQ
	EWKbcoZG6VikpNxZbWCPWwgH+p0i4XlWf53grB7mWWjg8kx9VCz+Wd/2QwX2bOj4an57QMLN4bG
	lfhBS3ozLEI6ZEW/Dg5+tuaQkBZil1w==
X-Gm-Gg: AZFdTZfOP4fe+m3zmL/IintmdAX+FZcraNiwUjeMnor4L8ErGfFjdrv0DkwtXuUXL1h
	Ci67pnHDPdk2D6+wrIBU0n3JCmq/LxxMY1ff+EsD7VsCnfaHxGj5+vvpJ86pEqEcmfGU3SBveRE
	vYBG1lsLovag+dUdS+h4BWku5bbh7KicIJ8tqLUvgljbrt5VJlCkyBZ49Pfza7go8uOCevsk7/4
	pkUfiIMChoGkhTXabbR/s1u/ZpKiUBufOVJ3cFqhscAh4P7w5ZpzS5r1a4snkT/FrZJ94I9gqGt
	4cAW2OHyICUkKJi6z5bsc2rqhiPWSteQ1uxddSzhuwWwedldyL1KaJ8J7x4ZzTh+ynw/lWONzhb
	eZ9V1C4GqhjZkOl/L6/5tAFklN0NGlcGvudWP4cTj8vG1PrcgXtFY9e8tUHuN0+T6nrMSQ0j+7J
	SCXqTaIXiofnOBt8g5h9ttsTQ09GQSLzIecnzh/ObtHI0qmJEPlXVBbFV1dA==
X-Received: by 2002:a05:690e:4011:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-6805e65fc40mr470225d50.6.1797036999808; Fri, 11 Dec 2026
 16:56:39 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Fri, 11 Dec 2026 18:56:28 -0600
X-Gm-Features: Aa3M54q-7CbsMnhhhZa4M4RleScWZTiRe55GD0l3kebB5KEDvb0jHE50pjODkO0
Message-ID: <CANxy8yQG6rE0F-T8w+vg+8HvPHUCOksKH=d3wOkG+t_quzW+=w@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Andre Przywara <andre.przywara@arm.com>, 
	Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 06:31:53PM +0100, Jernej =C5=A0krabec wrote:
> > +/* DCDC6 is not connected */
> > +&reg_dcdc6 {
> > + status =3D "disabled";
> > +};
>
> This node is redundant.

Thanks Jernej, I agree to it.
I will drop the node in v4 and keep only the comment line.

Thanks,
Rajan
