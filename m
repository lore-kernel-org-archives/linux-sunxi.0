Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902501;
	b=ZsORN/XIzaj4Ve8bGKTqYH79K+5MyajSk9XkkkKlzXUD0h7H4P9ng2KvsLaq8EIyJtuy
	 BNkITwemS5yUnUOFAfRKieBslavWPkTewAQh0aWykWeFFs9t756v2R6MDhcKvx2rTtPEd
	 O8PaXONvlH2Nu+Cmi4gPt6WAaqjjBWaFqwWGQ3iSzH2otxGKkHQ/e5AsDbgargkkwTphk
	 5Cad4T80nh0AA8d5iGRgYr5qHNQ61AUowwDXK5igPLk1Dxk42VEr+5o+ORQ0TFHMu+g5O
	 b2tERQUEpE9ay3GrbqQHO/4U95N4PqVRHKcqqvgB+/etC+pk14tCBPtYnNzmwZsjvKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=;
	b=XHVPEznDNovI6izI4Y1EFp48lxKXg+hXIHcTEUP70ANLBTrDWls5qltvXDqqRSQYz8IS
	 Cl01T1j/LwqzTvAfl/pC+YinGpxCFMrqr9u3qGwC7Hgj1Mdqo32igtENl2xglTe9GdUuo
	 BLWzgcK5ASTZkkr4b66ekGdtsxL+reISDX0LKXSzYsRlB8xpUgAWqfpWUF3ODznnFJZ/I
	 74XHhfrLUyDvmbyoKnmBpTavMnFbQmXzNxILbqYo7Z/XgXxRdQy7Ao6Enpo0gcCeSxyvH
	 4ykW2aMezJMCrLgtWiTR27zZVQYOt2/34824qRjUq8xc7YZFyGN81LtOdOYQmFCcyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DisUaWqO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUgSPvOe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3DC606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DisUaWqO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUgSPvOe
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7439I3135482
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z8jgahLRwg3gT2VXv4DcAw3e
	LLJPLWOGlGGdvSVU2jk=; b=DisUaWqOdBxE3UXUA2kIEsq7vUE7/2fyScjcqWC3
	de9MWkN+bNVc4l0v7IhcHAY8GM3PfJjtkUHFNhus6ukD1GvAQ7CwcDnEH2Z5xMqY
	NPL64gFzPd9n3S2KsmaWfO9wN8BD1rTq0xjODF6ACwGERIV3GHtCdQnTIbS7oMpi
	E9QzjDEIUWHBwYLmFz+fCo8MzNGxZTuf9c6SMR37Nw5CYiKO7Q625YhLsaGC9J77
	UFPhh78Y+C/vQS2E+HX1PtafjF/9rST+9PqmVxhdL9+bOqWZTRj6yo5BHPikKnsP
	rLR/gijvfmt0MobmKrIU9O1fDv9PDfxb5GCDIMVGEv7slA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523x4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:35:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so39258581cf.2
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796902499; x=1797507299; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=;
        b=HUgSPvOe4oVnd7SQhfoQiNh1yvKARZ6ouh+w0WTvNlpipudXm6uBo3B8AnIKJ434DY
         rpOZFeL3ZiJ7c6QjbtExB4Vhz7jbX9NWVP2GU/9TWoqMJu45W1mEb6ZsDZ6CbiqLDB6A
         3qS240UKN0peypqxWlMnSQTP2dQXBbSIre1tg9FBYOSguhaCWengcOrWTRrCLsH86Vf2
         aXN83asSd7dsUteuY/g5CKcKsuEDH05axBbGbLkCQNK2MCfdgF9yCbDgdGkDcHI6Rhid
         gIwmcC9gFAS9fqGwUq9NFimhih5DnS8SNzxTevswWdz4+A46CJH8UCy2GKdD0CgRFggk
         eXKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902499; x=1797507299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z8jgahLRwg3gT2VXv4DcAw3eLLJPLWOGlGGdvSVU2jk=;
        b=iZNk6J6cmo2aVOEKAvC+d91lsUWKV0u5XdP9/vQSEdDjD9m9nj5RAJNdmeNzeALvCy
         T2oi5LfWmcEK1cNOb+E+vlARgA+FuGffm9dxwOvYDoc21hTWIHW+OtwQBUFt6tt1E8HW
         zVeHCcVSwPXStBxdupY9EyaHWgcdxR76vo5TGpJtX3Z5i2S/ioLKuUtxPtdoyUxW95gk
         q/uy5a/sJFy27Dk/7zAXF4mJTtvzzNCHRS8YGby7FxmNRir3ty5VfQPZLtKatfO8UjAX
         Mkvv9FlfI/P35xzEc7vO78cruK5DQ9vdtYsbdZYgsVgcC8lkk+xhKH6gyOM6C+324Hdv
         A1Jg==
X-Forwarded-Encrypted: i=1; AL+hErFHiT7IfEgPp0+6tpNK8NKodTipSzIZfbeqGTtsHVvRSr0GCVm4wuS/K3I752lZmKwu20tBULbKam/V7g==@lists.linux.dev
X-Gm-Message-State: APuU4Z9Hay+G7IbD5Zeu0O1+i5yPMIPcYDUx3vBHDrtnON5hoO8s75br
	o4NoaiGCIY6D1LBrwYWZ/BCr+oRHRQNeiytID/mLBbz2klirT/fxpOz1ErgxidqWAP/O+PsNoe6
	Y/8d6Wjt63+eVq4791ap+BQK1I3AQStAvWpbNPttKj2RXl8upqieP3xGkPOiV3dP06g==
X-Gm-Gg: AZFdTZeCo7QS4tOOBtU964DC1Gg+p/17IX41RBhPRbyGpkElsViAxQyHZvbgq8A2y0B
	mY1DB7mNli8TC0IYTTC4K9rsDKYVIR9gV2qJ8vyxpMCIehF1HVTYRVB5S6Nc0w4sewJoeK6Xn7G
	jhhsZ8WNNdKXLgaFxMxaCwiPLRMyr4Y9hNdbLFB2m7FzRgezV9q4KnN/Wyu3jBA3tQ3wVl0IS0d
	14DedgP7cfU+W+mjv3510Y+O6G0p6fW6rf00YPfz8TJ6En6rr0QHsh7pCK9A0DmztUTuFu5YhsW
	fqOFD7J0o33Xst+jp+B2VdSCeZ7mgsMlRHPhgNk/8/A+wx5rk+N8TlNvqChIuSXAa2C3zOWOULK
	JmL6qck8GhOecRcGkddITLkuvSdvO7DayqDH9pZonWPVNEUHY6nPdPzNJgHIXptQ=
X-Received: by 2002:a05:622a:4184:b0:55c:cdb4:9e73 with SMTP id d75a77b69052e-55e7da4fafdmr80353691cf.48.1796902499339;
        Thu, 10 Dec 2026 03:34:59 -0800 (PST)
X-Received: by 2002:a05:622a:4184:b0:55c:cdb4:9e73 with SMTP id d75a77b69052e-55e7da4fafdmr80353181cf.48.1796902498753;
        Thu, 10 Dec 2026 03:34:58 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm49755145e9.5.2026.12.10.03.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:34:57 -0800 (PST)
Date: Thu, 10 Dec 2026 12:34:56 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>,
        Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v2 0/2] net: stmmac: preliminary RXC gating fixes
Message-ID: <axqOYKnc1stMAxsK@lore-desk>
References: <20261210-stmmac-rxc-clock-fix-p0-v2-0-eded2a70d723@oss.qualcomm.com>
 <179690119259.3307.4563272471165147975@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y/3mPTU+WShZJsYa"
Content-Disposition: inline
In-Reply-To: <179690119259.3307.4563272471165147975@kernel.org>
X-Proofpoint-GUID: S230zyKeflMyTqtKUF8ihlE90n3IDuOB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXwd7zDdkzO4tV
 TFJGLoYXz19T23g5iNEpxFkGvy8CZRTbjVPyRGClE2DodlqiiO+xh65w/knO1DjjwgPVA58nLV+
 Tbb4IO5WRfegeekPY6TDm3Ir0NtaVmMl+xrm2hyqYNjrARAIOGdXfvUl1aQZPCR/E2XT+K9gwci
 ZMIbtmIUybajEBfswWTVJVjfi3U3eVzRdDVxfeM3B2xwmzaZV8sPkBm/4myIEvSAzRTKuPcnubv
 72weOSNdsDVFrcWauInmiTfATJ5HnkGSn50F3sliM2mNZYplt/A6qN6RnyRQG6x52IfunD+9kUc
 vQNg2t3U+iD5vdh4DuGSCoJvg7+ivPhEMcd2C4pT7sfxqTY+4p/KNu//30JjxcC+U2W5IR2/ba4
 /jIi+owUUTSeKwl/fxad5P7TlgRoDG8SxaB6W1+QZprXvemFBoOQPQEunPvmRnUNn5iN7XfqHjM
 VLxiB20ifxWJ+4tYZqg==
X-Proofpoint-ORIG-GUID: S230zyKeflMyTqtKUF8ihlE90n3IDuOB
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a8e64 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=ognklHNDKj2QzBCLbbYA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXy2pjevDk8bTO
 77hLv434jLM1YP9WSAsGd7PzC1J5in6lsf/ARV6nhIrlKxP7hR8KTCts77uLut4VGoOCjr6/2di
 n9diRlzXVpdCxcn1SZeMMQ/YW1UWPiI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

--y/3mPTU+WShZJsYa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

These issues have been reported by sashiko.

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

hey are real issues reported by sashiko.

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested it on a Qualcomm rb3-gen2 board.

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--y/3mPTU+WShZJsYa
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxqOYAAKCRA6cBh0uS2t
rMWsAQCXXTVHES2L0pKzDDEyRonZZ5E35Ldz98ntZSDshxbriwEAy9YFNRFxxHTa
fm4MTMlkIsZ3A21G0zBR7t/KU5RyvAs=
=tGC8
-----END PGP SIGNATURE-----

--y/3mPTU+WShZJsYa--
