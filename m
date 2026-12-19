Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713623;
	b=FZ5JECxgxkqBT/pQWeS3CRC50+Gwe3XAuNLAKglBkRGwg5ydksMMkrng9aaVcBQrs0YI
	 PNceWSNJjtceUGuWd1iyspPykJCIo6Vhvj1kZgYEzQyLv/jIh6PcE8IHj15Bz/c+Mp3aD
	 J+F9EcQ7bDNy6DRWkhr6EF8p1QDXjR+3JPixIO5KNURD+D942wjhiWy6frCdzc6sTIxOL
	 T6IT66DoJtutxUCkfmwTa/8W8ScmiuW3YjL7i99kHJazVPg4w5+mIiiwrwwY9qvlSzj2E
	 Ls8tTuc1huOqg1vDtbI9PH9+WhUhZ9uR99lZVZoaiwFSRE4MqgptRId3aBLWeyNSe4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
	b=mlzOHgzxeSIWV/CxuVENUf7X3n1JUSdd7+bxekDwHp7l16eD7pwyhsBLxbGE5gzPYYzM
	 W7decOtVfilJE13EDF+RplmfH/CmKym6rSXGHSIcreKtI1uy3+hsO3jTIsqzTsfZ5+LDM
	 qVGFIlT/8W01OxBCLSrR5FHS+ZM1J2U8V8c0FWjJFyPIj5o5J4bUV6rkptkXb7sdRSts3
	 Uwd8CvEiSyMP7c7xem+Ef9znGfPnLT6Zw5p77xk7sH3zLyjA4yypeF/GhNrZVFsUCscWm
	 noUkZTyWaeHHbnJKoqxTjrmQdhOhDfdpOw7aok763gxt/aAdjJZQ2muxJ3PQaO7qjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uM/R6F37";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5C2606A332
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM/R6F37
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1190687f8f.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:53:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713622; x=1798318422; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=uM/R6F37lKfvke3LeNAevw87fX2yD7lXafL4eVRvHz26Fnyh7fRhYugK+P4B06AI6w
         4jiNE/jjnSh/pbIYfp8T8C6QEK/DYcuuqMlzu6EjdYSevkK1EQvITnHXvoqFXD4LQm7/
         c9hHq9a1ti3VPgIFjHNwzwKEDFv6S4xAJ/8lDpvJ8YIUgLzMIugCgiAff0sXGAMyAuOX
         jbUqCoHuviIEE93dhgdgL+6Mef/xyMu4i4HH7Z8bOmeAb3CkTL8IUwD0+H0C56uOlRuR
         9j9g5X+BT26GWdtS3C+xD4QC7ofnzTEG8z6ZtVLcL0oQOyuvwfpU/+fB3CkWm1VgKn4w
         JgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713622; x=1798318422;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sR8mcKS7ngn2JTwO/Z0M1+LBbOz3HNQYY/X+QfOOHw=;
        b=bUPIWPZM3O91ePv7+h1jqR+4eyJDC3z030sgNxf81nd9xc9JI8+AWP42Wg0CTpfsDD
         7FFnXPNbWMAtTkOA7vpcJE12lAe9Ic2hnfkKMlbwvSrUqNT5Kp0W/PF/qg4Hh/UHhU8N
         /dBuMlotiUVCggmif+cNSki6yjHI7319jMW91ZC5CoZKmPmqkcrq1S1F4NICkbSih4gX
         ui3jFqOE/67vkp4JOmPrU6vGJmwDIM6sZ64Iblf9VwZ02LGBdutynZxUM0Us37YG/7zj
         +EXUe/w8xRlMZxsJuJNqtG5RdB1/DiludRqYwkxrhTTbrl5X+GYM9lbnlQzwGX58YCo/
         e9Rg==
X-Forwarded-Encrypted: i=1; AL+hErGKPgC9jSV9LP5wLQc6HuDq2XZ/PDdtP2l87ggS9PiAj6UUT3fUIQDgRtedLnTXAIl7bU10yB6/XBH77w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGevUaQUcCh5b2363JXwZ9SilAuvXiq9kMlEeHZPlBUBhD/wtOV
	p1L+yavNefpRa5KSjoDmIS0KUDfcamTkXZd2M4fl71LUowkwfSsQOzVoImiX6g==
X-Gm-Gg: AZFdTZdgwzJNuPIApluF3ubSEsITz3pEv9DG5BNf7IwqpjpDDxrj/VqCV/oDMA9qMUB
	E9BrVz8ozrAapkj9S11WpuLMNE75VGdmMfSIRSIdvVT0sf28ZyucSMGGG4kPG6y2j6Sa5GUvunz
	Eag8dPKCoY0TPEqqmDiPiLvloRy32OFTO5xBjRUAaswXGJVj0LlqtVgFOWUfVyHpe8oDeDj4FPK
	0+5gHHigkKU70njU00eiWrR7wqRufA3+LaaoAt17BS6o0rhwv/dOnn6disG/Ieqehg4BuXxexyP
	+p44zXNlCR7WDUmSk0vFLlGlKHvNqjek1p72Jy5xbwMVxCd0qr91btKwd3Ndpwxa9vOYbJ3Ss+I
	NF0ewM/pAU7xyCR4cD0q0KeEPwMFpoyi0c5WO7EuEUq0c+fbIQZh461qO8s0GWuSaiXgoQrk+c9
	nEfy+v3ozMXgxOEFkAriGRZGjd4eyC+Ll4eH07/0YCYX8PE2qF8H4S6tUx2qkXNq+fCvlbH2kXV
	LD+pOeLtczKSKRLc5uXxck7q9TsvSOlbQSO/ATrBG7HP5taJTxd4wRQ0kjVgXLlxyUmPoUZ27+q
	OSL6wF5yir0MPsE6e8qN2HiQV83TlSyDhoG4++6vNk1kaJAnNbwoCWFp6LSzALtsO5Du85h2JJ1
	qoIxuz+/u6j7zqGgn74SEzSN9FDbE95U=
X-Received: by 2002:a05:6000:2484:b0:4ef:21d8:f250 with SMTP id ffacd0b85a97d-4ef21d8f456mr3550904f8f.2.1797713621609;
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm2890769f8f.44.2026.12.19.12.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:41 -0800 (PST)
Message-ID: <cbd48874d0c5d006fc29925174053f63fbfefbab.camel@gmail.com>
Subject: Re: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable
 audio
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:39 +0100
In-Reply-To: <sashiko-outbox-279823@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-6-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279823@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:41 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: allwinner: missing pin-switches in helperboard
> =C2=A0 sound node
> --
>=20
> commit 349ecac82c0cbeb7d945b40ae4bdb8c38b475409
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a133: helperboard: Enable audio
>=20
> This commit enables the A100 audio codec and sound card on the Baijie
> HelperBoard A133, wiring up the codec supplies, external speaker amplifie=
r,
> and audio routing.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts =
b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > index 694c0cacf9064..d93dcb408f4ca 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
>=20
> [ ... ]
>=20
> > @@ -127,6 +138,26 @@ &rgmii0_pins {
> > =C2=A0=09drive-strength =3D <30>;
> > =C2=A0};
> > =C2=A0
> > +&sound {
> > +=09simple-audio-card,name =3D "HelperBoard A133";
> > +=09simple-audio-card,aux-devs =3D <&speaker_amp>;
> > +=09simple-audio-card,widgets =3D "Headphone", "Headphone Jack",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Headset Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Microphone", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker", "Internal Speaker";
> > +=09simple-audio-card,routing =3D "Headphone Jack", "HPOUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headphone Jack", "HPOUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INL", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Speaker Amp INR", "LINEOUT",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTL",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Speaker", "Speaker Amp OUTR",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Internal Microphone", "MBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC1", "Internal Microphone",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "Headset Microphone", "HBIAS",
> > +=09=09=09=09=C2=A0=C2=A0=C2=A0 "MIC2", "Headset Microphone";
> > +=09status =3D "okay";
> > +};
>=20
> [Severity: Medium]
> Should this node declare simple-audio-card,pin-switches so userspace can
> independently disable or power down the headphone and speaker paths?
>=20
> In sun50i-a100-codec.c, Headphone Amp and Line Out Amp are unconditional
> DAPM output drivers with no codec-level DAPM switches, and
> simple-audio-amplifier controls the PB7 enable GPIO solely through DAPM
> power state.
>=20
> Without simple-audio-card,pin-switches, every playback stream powers on
> both outputs at once and plays simultaneously through headphones and the
> internal speaker, with no ALSA control to mute or power down either path
> independently.
>=20
> Capture likewise enables both MBIAS and HBIAS with no switch to gate an
> unused microphone.=C2=A0 Listing "Headphone Jack" and "Internal Speaker" =
(and
> the microphone widgets) in simple-audio-card,pin-switches would let
> userspace select and power-gate each path.

That's interesting! I'll look into implementing them!

--=20
Alexander Sverdlin.
