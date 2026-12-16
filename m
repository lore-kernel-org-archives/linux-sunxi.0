Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453253;
	b=A5M7dKpVlSccc8g3MTQy/iao7vzkeTJ2GIKmYzaLwviRHPa6cV+Cx8H0yvAPHLw2Rpaj
	 1ebHSPZ7TOxHdcuMwGU07noKurpHRDnMWwZp/5SiWlnEkntiNceel/XIJ+aa34YHeDRb6
	 +3feOxbCXcmEPq5aElgHKH8zqnqFDIF+QifSmwz6emLxDdNyLR45OgTPvVnGCOTGWt9WH
	 ofJgF1WbrvdI2zi01IW/+SEkwc9v9n89tivQaDO1wLds+anslKhFaF5JRW5Xb44k9swnA
	 1I7CI7fV16fzaTwPbLSCM+qAez6z7ptFHdNm7AmV2zJZvCRlInUSo3Zp2o50dRENLgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
	b=QCwtrJoljlgVKX3GRES53vjlxg7rtKVhRi/zQNnPzM7BWcjABWnY9e3OkZyndVmybVji
	 2Cl8DEEKDVrp7rDr/gqy8WSaRSxRe6dHaHYviF+wcSYW1gw4zvaMPuvMUCDukBwOonqAN
	 paX/jkfw8gRGhJ4t7XeS+13PObSftMtq6z/ZPoAuxUFfRQqMND8qIBnzsChhCvhqb7N7r
	 LCXz/fUSVartMr9qT0BhFk7d6lpf9iU1K7BXI9svz7Cq87oES8gNYti+QTypKkjr8Xd3t
	 ImfpB6Lr0Ge0lWSjVJFd6OIxAHWPhwQa0VwgFwJ5TOI79is5aIYxU2DwNUA9yPVmPsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJq42b3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2F0606A691
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 20:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2F0606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJq42b3A
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f037541aefso792926e0c.1
        for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 12:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453252; cv=none;
        d=google.com; s=arc-20260327;
        b=g70oFfXbmB2M6Hk4bA14DyZPUuSphrxFOL1TCJaf554cNzsIyC34Mwc0UJOE2hr2qe
         8fihbKjt5uZfi2/d7ciDjfjaveiFgu44AUIhnxg8/77Ij+s+Qa5HJ8gochtJ2h8lxZOe
         LL5Pbbhd5WckEX4XARGwMe0+jzA1f9VvUYQpLSBkXnSxDqTqro2GYABZpW8qj93A0y+y
         UKw0DgroIV3v5L728GQSk8iqDtzGQPpjuPWsRumfufGcY2lHZ6anSRGCKfWKMHhAgm4U
         frDDUQcbAXDHeVQpvTjboRNVLJLwGpqe3ISmXmSxrstGbdN54VHjK3c4JGV3uvRtmlQm
         ZeBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        fh=gnyYJBvclIAuI/pb9UknRD+iZhbXXrJtSnUN7rxXzBw=;
        b=qP7x3VL1HD3xduV4+wWoyaG7e9WVGJ782N8US7G7bSMDBGGDXuihZVPgflOaFe7muC
         UGu1njJsm8V3JZQwjDGkIHvjUgAN8ZS1jNkz/sDx2oEzpg2024JNlxMb7Ab6MN3Aq0ol
         mqqVPRW8oIb/YAWrhcVy4l885wYwed23CvywGzVY+Jvtd43InXHFzkxyA+aMkbbARmJr
         sjPpNFjRvZHaLurOyzp7VaA5zH/2cYe+7k387SsAnSU+WloJDZuVv0EAIpsgTnFWzX4i
         gEF1THHAtLU+dkIUtHKrvQ0Hh2ASjhusqSYw4Sd2wHNgjYhw4DIl1kUh/DT6P4lZdtEi
         AYUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453252; x=1798058052; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=kJq42b3A1qsw1O5MB4loPt0zXPw0I5G5M73LVEExFIePfJvKP1jLKW8s/pgtgrTS8y
         ILrEP5ANciCa5e2aQSC5eO1xLsKSvB45txplEPoMRcWByUU636y7HaLo6a0CQdYat1T9
         BabzZr5dKEuzPTOnp1VDDdv0Sg4+1XuoP/B47d9DEjdCKkiDMltHKKwLVN+wgSzGV4nO
         cx/eQVfWQAJB05DoS6jsWZ3UmbGlOdsaDnxnMBZBm9z7VV9nDDAnGHiuclK/aaVNG58u
         1t8I+ZSAUIlF3ILsqo0Q0FX7vla98KOGtGfniEapnm/DvLch4bOntj3gcTJVXLYV2F7F
         qNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453252; x=1798058052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5D+AE0sKFtEAL2bCc2L+K1ALHulipvLAjFsXLROXW0=;
        b=0wJsNhDIoTUZ+BN+XEyL8eSeNNf+FEAhoEb2/mz6CWpa5eM7qc8EpIcBXWZ4e+8+5/
         t3Qhj/iq7Bsz3CVJTlviYGYB8i5YaoIuFmvZDWldI05oVBuVjvdpxoRbfm8FkbuRPiHv
         NhJ7Jaj0mN7KaK11rJObjZDTKSVygxdUbrvS16GOwV1+v+jDmVBYleN3P/9XbjGOBs38
         bEMzAA4QaTaKAu7Sh7xP4CulPs030c8jYjZ1GNO2cmVfrdssoM9MyiyNeyVjErtUAVF/
         m9aXBCrJyehGNntW9yCH2u4kZofweUqff4+FHBAr4lq1fw5/4T44B0DGR0zXZl6ZSNjy
         4PqQ==
X-Forwarded-Encrypted: i=1; AL+hErHeEHJ1JeSbjFRAaBd4TiddtdiZtvu5K6LXExBFfBFd04Fh+XiZ0tcL1zbOZSqYqCACNY/nqCkoofbVNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uECXyL93u3LQf2BZ3EpDWX5b8gLiG4JvdUbjeTbMoeVfVt+CKED
	cAw+gAkFKur0/t3sxTO+iJTNJbk90MDCULJGnaX0Vqce7xJeFJ1ZXZtVh0PkURWNOjLNXkRxLgO
	wLLwk90mo7F39cnhXhB3ANmJj8JfEyrA=
X-Gm-Gg: AZFdTZeL/4hJ87BsvZJZcpRnLSyX3pqsmELZ8T5R/hITMygbqLPvcGiQyUyDvPzOzb0
	4UMzf2SpIzo8uVsczSaVgu288wI89WJQ9kptxhnyWtouApH58BQAIWMamIItz2GYpDEU9noa4fi
	4K5XIOOCYZv8txzSpkmT7+1qew4pnIcD5D2YRTfIT6vdMzjKy9unOoEgGftP1hoRjzAg2wgp99V
	yU9TEvekaLtVbkACG4OidwXWdd0uSFIyavltDbceccQe5cxyN4HFg+PuKpGV8jCuR7hYf/ikkCc
	QJa9n8MibLh8gZjR+0NInq0fA9iwonaNx1glDKXpAAhndUByB22YaUIY0vQ3Kz7JyKlv8BZuSN+
	FSz9HGBh5Vdo3W6rO06NaBB9LaSMCghVCQOur77cPh5A0s9OI11DeTjbMTRgDUThesP39YjTD9c
	ymUgYduAOBOsK4xG9Yxcxn7Q2jWeS9iHrs2xhtGvzfnhF9QKeryIfQTtbPGZlEN1MYI0ocnJRZl
	B3IOG45osMmWzgYS7aAe5L44ZvmXar7Ff65EHaI2QugGn17X2LoRQ==
X-Received: by 2002:ac5:c859:0:b0:5f0:3bad:1a10 with SMTP id
 71dfb90a1353d-5f1ab6c5c58mr1914313e0c.18.1797453252072; Wed, 16 Dec 2026
 12:34:12 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun8i-rxall-v1-v6-5-784f50f01fcb@gmail.com> <179744872639.3136.10728633375371763433@kernel.org>
In-Reply-To: <179744872639.3136.10728633375371763433@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 13:34:00 -0700
X-Gm-Features: Aa3M54qIxP8GxolXaHONhbVrBbXf9sSUR8uVI1JCBKobqinR6u_ZhpqpaG3htA0
Message-ID: <CADvTj4qYkvtrj+T7YE_hN3NqFjvtM7f7zbZ_=kpe_vdcGyNL_A@mail.gmail.com>
Subject: Re: [PATCH net-next v6 5/7] net: stmmac: dwmac-sun8i: serialize
 receive control updates
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, maxime.chevallier@bootlin.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, 
	wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	clabbe.montjoie@gmail.com, willemb@google.com, nbb@tipi-net.de, 
	boon.leong.ong@intel.com, kuba@kernel.org, cfsworks@gmail.com, 
	o.rempel@pengutronix.de, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:18=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch fixes the XDP-vs-phylink read-modify-write race only
>   for sun8i's EMAC_RX_CTL0.
>
> --
>
> net: stmmac: dwmac-sun8i: serialize receive control updates
>
> This commit puts the per-MAC spinlock around the EMAC_RX_CTL0/EMAC_TX_CTL=
0
> read-modify-write sequences in sun8i_dwmac_set_mac() and
> sun8i_dwmac_flow_ctrl(). Without the lock, an XDP attach or detach during
> link-up can undo the negotiated RX pause setting. The commit also renames
> irq_ctrl_lock to reg_lock and updates all users.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net=
/ethernet/stmicro/stmmac/common.h
> > index add63eea97fa2..3ccd84fad2f98 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> > @@ -655,10 +655,8 @@ struct mac_device_info {
> >       bool additional_32_addr;
> >       bool additional_64_addr;
> >
> > -     /* This spinlock protects read-modify-write of the interrupt
> > -      * mask/enable registers.
> > -      */
> > -     spinlock_t irq_ctrl_lock;
> > +     /* Serializes updates to shared MAC control registers. */
> > +     spinlock_t reg_lock;
> >  };
>
> [Severity: Medium]
> The commit message blames the generic XDP path ("The XDP path stops and
> restarts the MAC without stopping phylink"). The Fixes: tag points at the
> generic XDP commit ac746c8520d9. Is the same race still open on the
> non-sun8i cores?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> under RTNL. Both toggle the MAC through stmmac_mac_set() while phylink
> keeps running.
>
> The phylink resolve worker does not take RTNL, so stmmac_mac_link_up() ca=
n
> run at the same time. It does an unlocked read-modify-write of
> MAC_CTRL_REG:
>
> drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_mac_link_up() {
>     ...
>         old_ctrl =3D readl(priv->ioaddr + MAC_CTRL_REG);
>         ctrl =3D old_ctrl & ~priv->hw->link.speed_mask;
>     ...
>         if (ctrl !=3D old_ctrl)
>                 writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
>     ...
> }
>
> The generic set_mac callbacks change the same register without reg_lock:
>
> drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c:stmmac_set_mac() {
>     ...
>         old_val =3D readl(ioaddr + MAC_CTRL_REG);
>         value =3D old_val;
>     ...
>         if (value !=3D old_val)
>                 writel(value, ioaddr + MAC_CTRL_REG);
> }
>
> stmmac_dwmac4_set_mac() does the same on GMAC_CONFIG, and
> dwxgmac2_set_mac() does it on XGMAC_TX_CONFIG. Both registers are at
> offset 0x0, the register stmmac_mac_link_up() treats as MAC_CTRL_REG.
>
> Consider this sequence:
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     reads MAC_CTRL_REG (old speed, RE/TE clear)
>
> stmmac_mac_link_up()
>     writes the new speed/duplex to MAC_CTRL_REG
>
> stmmac_xdp_open()->stmmac_mac_set(true)
>     writes back the old speed with RE/TE set
>
> stmmac_mac_link_up()->stmmac_mac_set(true)
>     sees RE/TE already set, value =3D=3D old_val, writes nothing
>
> Couldn't this leave dwmac100, dwmac1000, dwmac4/5 or xgmac running at a
> stale speed/duplex while phylink reports the negotiated mode? That would
> last until the next link change.

Yes, this looks like a separate pre-existing race on those MACs.

On sun8i the speed and duplex settings are in EMAC_BASIC_CTL0, while
the transmitter and receiver enable bits are in EMAC_TX_CTL0 and
EMAC_RX_CTL0 respectively.

The race being fixed here is specific to the RX pause setting sharing
EMAC_RX_CTL0 with the receiver enable bit. The generic XDP commit is
referenced in the Fixes: tag because it introduced the concurrent MAC
updates without stopping phylink.

> The RX pause symptom does look sun8i-specific, because the generic
> flow_ctrl callbacks write separate flow control registers. The speed/dupl=
ex
> form of the same race still seems reachable, though.
>
> The new comment says reg_lock "Serializes updates to shared MAC control
> registers". However, MAC_CTRL_REG is still updated without it. Would it
> make sense to do one of these?
>
> - Narrow the comment and the commit message to the sun8i registers.

I think narrowing the comment makes sense. The commit message already
describes the RX_CTL0 race specifically.

> - Also serialize the generic set_mac callbacks and the MAC_CTRL_REG updat=
e
>   in stmmac_mac_link_up(). fix_mac_speed() may sleep, so this would need
>   to re-read the register under the lock right before the write.

I think the generic speed/duplex race should be addressed in a
separate fix, as it affects different MAC implementations and requires
additional changes to the generic link-up path.

>
> - Stop the XDP path from toggling the MAC behind phylink's back.
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb%40gmail.com
