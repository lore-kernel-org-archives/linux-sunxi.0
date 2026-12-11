Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001237;
	b=nwfQVfBgXt8SNAc+P8gtMXplOLRskDw4pYx40mEn/DuOJGdgWlnvsLjuDhZvlK0QP+qJ
	 oW8m1/TNeQgJV8t3+mFDT8+fnMnVB2HXLvQdrmAsgf37fwOt0iuk/Dw9/cet0JxwhTWVE
	 AZezC9pyax3EO+rtoVjH9OV6ntviDCoR88AbL39s44uilaTHgWGZABbC2edEs11Dfwlr0
	 6GiPB8lr6HnKZElM83mE27cSwKb1Dj4i5Rbykn8Drkjkwk02qOQH4JoH/eP8V9D9c+usp
	 EmjAsOU1LYt+3XYF9vsUqG3g41hbQmQyQUROAzVT8RflMpOK3fABTgFu/fq6/Pm7V5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
	b=Ev4LSRZRLEbT6hWKr/iwRt4454CSKoJldYwsZpLMwabeMWlHLhC5IP9wd8b8J1JquBcs
	 TuZYSFR3uxEmq/sUQMYOnoUnSMmuuWqaAZQvgvL8BUfq6PnhW6pg4wbpzU4gXrpplY/RI
	 Dtlbif6EB3Ht40SMGtPAlnmLbvdnPs3DgOdSJ4VXX2ItVq5h/bTGPNrPlTYgkJVi6KAiw
	 x+DaMMn7CUZazyzvDIgNQB7PMxOoEcY/wcEiJJrqjbVV7sCccZJvP244nv6ZYRpPz9aFd
	 mcpYz2LhKmFTsTcNECgxHhfod7gAt5nl6JOk48k2cnmy8Q3jNHpcV0hJRjIV+5Z5gaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URNKLKI1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A957606A33A
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A957606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=URNKLKI1
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce175672d40so459257a12.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 07:00:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001237; cv=none;
        d=google.com; s=arc-20260327;
        b=obtD5Xia99QIGVYyW72WfzTUE2rbkxhkVlNFL7WHNx7v4+6OVPgNQAjLJz+3B9EssX
         VZeWwmSjTPl/5aro6MFa21HEkQbXZxYac14VbYfFVJDDsqo18c0Maj3ntXk07dji4tQp
         cm+p+2H/2saS3s5AdBM95DLPukMywqIYBkvhZNOEvEGzDLK66DGyEndW8Jxz6WpQsTKa
         02PC6DZ6xruCLkAV2MDkAsWYvAtAPzLZ4xd2uxCOvcBaBygN4QckNi46niuYxYBzdzD1
         YaAAoUIc84X4covRabSxIifKTAHnx7DCSxkOYuiZ1y6uKL2YvwaF2xrVjv6fZAu+bOU0
         2nGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        fh=Y1sNqpmC6lWG0EEL7ApUpsn6vpOLmpSV3whsVSmY/ac=;
        b=ExmA/id1KZf4Qt7azzIFut1PS14mjqskHwoRMoS6vh4NCMAnlOFmthPJ+ehogdJJ4P
         D+aJE8nIv73DfejPeWlAoZb+pLnjBwS5oObJqrWCg2l9dY/xRzwwnQmhCCSgtu3W6wEM
         1deh78z+h2u086qqNHVEmA9Jh5iia+aPca01YqR/74EAovY99TQl151swccAHrHvl2Pl
         iuzOPdI3GqKVIpNO+Z1gCGEjx1tXGUd983Seqzzt5zkBdf2upVpV06xq8TeCQpfGHBfq
         cQBIlBrSdp7E1u2j9rnt9ulEM3Q27JircmXR5k7wyx4+AjQ4KmXJ7pL3KcvO25jpta+/
         h9gA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001237; x=1797606037; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=URNKLKI1FxlAEc6Dvs3HLfGLXrwoDQxUZz3PUZZbAsuqTXSn9gIouEyDcjC8F8gzzS
         GH46xeiGuab6Nkui7dyJ42XOJj4BQDjUucgVxnFbavpfQP6z9Qw6jFCOYcqS7k+7T8eF
         6CmfLi+yC9CG9LwINnmME0Ho+Z3DUdoFR2qNg/Zbs6rwWKKYaD/GJnDOcGga1LN9biXK
         jPrdwFJi2pVdGyQG+HZtcgIHHw+C7ptvMO6WGovnrKRHHURlQyL7FmxM8P4yrL0Hxrcx
         l8aJQXwLsXFQk64tIkU8H/d3+qVmscjXoPpyc+AmLNcKyjMjYP7Dq3Za6czQereodsS3
         HHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001237; x=1797606037;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXstZVWtG8eD+329nRPIq23O/W6zVbnPGDHA0o/sBmw=;
        b=p/e/3iead7HttH+iE1TXqNhdnrzayfOzHKGAcp8DckMGo4wCqiDWkAB+bSXdRd75r2
         vmJ8+uwNT7+f/FBwc4FnS5DfUsKm3y5Q9HUN+/ZgdH0sHH160cJNQTj8Hp9+UI9hJ/Kh
         R3MKEmdub7lGLh2W1EkrsZ9mdE/cmrtD7jMBOubuByUFmP+bQgwy8mibHCiEqV6HQ3oy
         5kOCD4nh/BIe1AQa1wI1l/pPJLjjsKK6F/ZtwbiMdq23Ij6FwBisQnBm+gFTT7puf9+V
         KaAeAtFC+EC2zi4BIKr4svO3UxIiUxSvlE1IELQk8kZJy39pMkxqs35ZwT1wjMFZFwyf
         1/BA==
X-Forwarded-Encrypted: i=1; AL+hErEmGJ+ITwFclEHL1fsELOZHIkNLIZojTYKSosFn4ieGDuzrFtdezSElRu9M5wYgRWvBDFUVicDZIYcUcA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGAXkJbONpKdOwGpxD+ZpyMbjatx4tFvYBcPk5gQijjGSAJVmAn
	Jf88iA22MkVPWMTdydEb8QE1lVTu+T74ktuEaZNdzOMD+uA8SUXrvbZ/qskrevmrq5vMV4rS+aS
	h4H4Cn9dNLshaqSdbRTpAeHrEbj4SW8c=
X-Gm-Gg: AZFdTZfboub73iHVMDXmG8ZY/pyUaQipuyf1O4FcYk//Uw4oNBPGcVV0uDCUmXVxC2X
	qtseXKjtPHrgHqWaTDvJU60va2XdCL8odGUGtfLaL6RylSoFcXhdM+pt271JBK95/iBzkIITiQC
	PCljxj6N2F2NDwgibBD8L0xI/7kFXKW9EjoYqHuWX6Japu9wlyioQoLFeYur8ECz8Wt/qZqyV0t
	Mcg4FD6FbBS/s0RzZR3X2LJnWuLfA0Q3eHgec6a0vb+x1/brPgVtQXbu9yzHVH5NH2Ld3BJ6LEa
	ImGgTLUPL68Aks5a+fkdFlJ6/bxwm0M0Ze+NQZ4Bs/NrJb3udgnGHmT+czuCXn43ppH42grjX3b
	khl55fhfPjzojefwBQJzXs0qNKAD7TrF1KcYgeG8LIlknY+gbUDivc4n+H4XTzFlnZFRtN2XVFU
	ZsYiv4zFY+hqCX
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr33430595ad.4.1797001236353; Fri, 11 Dec 2026
 07:00:36 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
In-Reply-To: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 11 Dec 2026 15:00:26 +0000
X-Gm-Features: Aa3M54qDVwpvd2aI_FGf3sqMFvgVwRFqIFo64t6d5RKl9c2VUfEniEPkBsndBtY
Message-ID: <CAAxh=ju7vNgcDOCcNF6fr0bOUyy8TFfuEcH8-qKm3MBzJVerEg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:05 PM Linus Walleij <linusw@kernel.org> wrote:
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want

Yes, thanks.

Pablo

On Fri, Dec 11, 2026 at 1:05=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.c=
om> wrote:
> >
> > > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > > PortA. The A523 got a DT interrupt for its unimplemented PA bank to w=
ork
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks from the first one that has IRQs, map them to th=
e
> > > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB=
,
> > > PD, PF and PG) then needs no made-up interrupt.
> > >
> > > v5 RESEND:
> > > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no long=
er
> > >   carry the V861 context
> > > - add Chen-Yu's ack on 3/3
> >
> > This v5 version applied for fixes!
>
> BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
> you want and means less trouble for anyone as well as long as there
> are no conflicts.
>
> Yours,
> Linus Walleij
