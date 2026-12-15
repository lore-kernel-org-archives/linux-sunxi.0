Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333489;
	b=wrhYqL5IF1J0YFTOambllnvIT5c3d56zvmkuTn35H67HdiMrBypXy0zDVmNvQpg13pCP
	 48IIL3H+IN4WoNKT63XD/fSCh/jJg4b8agHf1REXZeWFNGmP5sSzj05p0E7Wnn/XCoaaj
	 upkPKWO2Lzf1JJSs8+eUs3pF/vDs2QNC24waKPsSAFhcHrQtxJaqJzQR/Fpr7EwAgwCvQ
	 tbZvfmww1+eaDGk7xQSOOHNg7v0BrbCBJV1BKJAz0kVFgjgxbXIL4/Ww1eqXT6pCm2M1H
	 QRODe4jxQopgzsWIBIPXLNu7KnQ+d/nakyOvq66S0Ac3/JHGqx9Fu3rE1VIBbVZJmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=;
	b=2zZg+rfB2SAEA4Z27AgvGrVU/sTqjMDTZvx3hAZHLT4rKbpOU+xPTQtS1rdgTF6jNLKk
	 wIv75Cm4RmG/FeLhYla5Lj0i4Nf+/ZCfmYKqaTlYLulywbbd2rVQPnTZe3P9KBlpXz+lN
	 qHzZjmDl+TQImrZVRp/fGtkLzeHSxA7dR5W04O8PdYzyM02jlxJp1/NOFg/tkskZngZR9
	 Awr1S5EhDk212/5YyfimnE7Lc4uOD/YeJ0daM9OkmLr46oGJf3zA105TJfJx+TV7ro4pQ
	 zpZJkbzeeVJf0QHDyHQcvvaU82w23/sQWEEtH1Vok67QSWUYjTlOwUOC0+0K+fImm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yeg0Lztz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UcO6/SKH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93B9606A6AF
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93B9606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yeg0Lztz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcO6/SKH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xD602170013
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iDQ7fL4OLnbDfRJmMAW9fLfL
	cvlsTd0RsEiPRpaVDMQ=; b=Yeg0Lztzref+1mMEOfZn3wIie39UFn2v7Y8prXrZ
	Wt06/fWNLeNyTW77055klvrS17KvGTWx/0g0E+DNshSKJJDl+ferL8Nr/DbxwlB2
	tUn2my1x5fzu0qztsh1E4G3GNRMIcw7OP6/t6Z20QTF6VjW7viNKLiiDUVUrOraK
	w6OLBS9tLsiio14KAhuvA4ZgoyBz8YamIdiWVzWRpkF3gPaSU9fdOZ8+fMnzoehh
	yOGVWkmaNUufTLiCefsvPLTPIC50R4JT6D+oq8aymDRAxnoOLjgsE5RB/MLatACu
	4/m7gHFX4t4KgiKjQOCG94eTnTx8524sBi4y2212FvslVw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaa1yf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 11:18:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso7377461cf.2
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 03:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333487; x=1797938287; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=;
        b=UcO6/SKHrmDIPJQLeWCz8EspCNWbuYnubuvKlcJ0v+it23azi9EE4ToP5U4XdnUCMg
         HkfW8YvL+bQ+3kSN9eK06gqRf9zks18gifjfym6jVk+OwKr/ZI8oUovTw1tVwJVYDCdc
         xw0jroMqg1ByjnDMViSzcQZ7kcJ/v7WBTOEDpBY/ioJn3U5tDQDJ/hlDl42yZh5RcE+i
         38klSso2lhHydzezzcFawT8J5zjkmgIPmpbwOwq1g3iK0L6Ytzmrjd0gyR/gWAGdnBMw
         FrEXMGNYKgOgU+7jI9qEUnQ38mrs9pr92n1M7Hbi9kErYf3APhND505SZm09NHXvHryu
         iwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333487; x=1797938287;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDQ7fL4OLnbDfRJmMAW9fLfLcvlsTd0RsEiPRpaVDMQ=;
        b=g6br43Ex9QoDXXTGmHRLZoGTYeRNCUZSU8IVa5MJzZLvOxi9B7GHZ37XnSj5IVBqvn
         BWTNjgqo4CmW9vFvcK98DqBOTYK/Gb4S26yuuoZwOpNT3/3bMg8IfiPr/s55OiNFbRt6
         vGeHOvQAg4sU6yGctpZdye0CkqWAc4S3kBVbBx4JF9gOKhd4oATcMzIDKStfqZGInviz
         ZU9FAblSrmJ2Jt0w477wgHgjfnwDJV9NEO1pAQS+vaVgFI+Wm1xi+l7wcMF8xs4+IZWi
         43frJYnzcr1o0jLKpqkRkvdcYAt7FyWdrpA7++BwJTGfKqGOjbnukGqc/0szgUBwVwgH
         klew==
X-Forwarded-Encrypted: i=1; AL+hErE9d0bmKuaWS1IOudwQeL90Bps5y5P/klfICWh3QZGyl5kS3hZ7u0GwHZAbSWlSi63p33QE3w2t4oJr1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGW02hTVbkW1p9UWDnBq/pYkk5XXW4yHSEWDcK3BmvtXpgIXLIz
	puOua0r8XrDblON4/bPHbD803A3xgqDxnehlJ9hscRbNmmDsqzqxMIO1cSpHiHkjLHEJYWYZdZO
	GU31jv8iBanuIDGmLqaCYDtrv3EogSJEnJiYr5tVmaxkLDE/XEaTy1bGsKzwK8jr8Wg==
X-Gm-Gg: AZFdTZePKmK9VWJqHCuuMUhTxp8ysGaov5pDx4LKw87vw7+b6/j7DRfIVxXyiR+SFq/
	3StB23qN8CF8w2tCAqZpNQYaB38J/V07Y1X/BtaWiqFLYHroejyZNr8U6iV6nOujezmoB/+2y1v
	gnd991VM2H31uEB79dy0u6TIJ1c48dpF5Jt0ZGDpPWhEtDqaA3lnBniaBJXT4zi8vSitNXMHqnO
	wrPIT/IYh/02C3lt+d+xHG44UPtcLbMEfRexJixd8Vz59fZ2ubAi9yWparst8ndj/dAklgiKcVv
	fsc94QIMYm0lcOd8+690EsEkuoqPsPPy0gOg/UkwPPBYSsd/WuEwVt0bggaCAUMwWzJV3tHO9Rx
	Zs9mz/NR7B7WHWMCEjz7q8ThT+I4tz+wvkULRPIfQhwGJzNfeLNQOPTiotiZijmwoCV/NIjtB9X
	c=
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr136352461cf.52.1797333487015;
        Tue, 15 Dec 2026 03:18:07 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr136351841cf.52.1797333486374;
        Tue, 15 Dec 2026 03:18:06 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3052010f8f.35.2026.12.15.03.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:18:05 -0800 (PST)
Date: Tue, 15 Dec 2026 12:18:04 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH net-next v3 0/3] net: stmmac: preliminary RXC gating fixes
Message-ID: <ayEh7FV0bOcGEXCN@lore-desk>
References: <20261215-stmmac-rxc-clock-fix-p0-v3-0-1abd8c0394ad@oss.qualcomm.com>
 <179733192557.3294.10962987771671125039@kernel.org>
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
	protocol="application/pgp-signature"; boundary="MyifRF9bK15x5gFK"
Content-Disposition: inline
In-Reply-To: <179733192557.3294.10962987771671125039@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfXzFeb7RYiGttY
 w2g21COfv0BbJu1Z4B1vyeHQVJWPkcYekCFlJTKiRe4A0C8FJgRt3nBNOcUygMQAK/UUVsSnqtQ
 znmOXn7tTobO/AiTBnCgcl/hpix25ZQ=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2121f0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=6Zs6w-SHuZGTWxFKPF0A:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: f4lQ3_xTiLmKADwg1CM7Y_mkpYlpXx5-
X-Proofpoint-GUID: f4lQ3_xTiLmKADwg1CM7Y_mkpYlpXx5-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX2Pw3jL1rP9WA
 LDNSQDHj1nTMOZhAE4A+ZUr+uBI7zFLq//o+zzOzTi9OYjE6fIb+t8Q7UDDnCErtO4jFrxiYBaV
 grthjkZf1iLDkQ7C8IoqsHXL5aRw4jgeYU+4cdqyebdUllyT7JnCW3aWU/RJPZRr+yseew61gae
 JjfNsUQ18R4p3D3tjyKG/es4J73zFv088aQknmNyDSkaRRzKQ4pQ2AW/An2oZ9WG7qlXR98ck11
 F7Jnrs1ojypDFhhX5/Vq/+PyQLHciaz8xOSur/sPpVrSDtj3MPL/Al76nOi4UkdXW1gbzAxC7s8
 P18PCO6NjbISdxsNWXYoAyFdlEQe2HocDpFHEgnBr9xiiUBhTmnKvJn13V9TemgR1py+/VtNPBz
 g6gwPiqFwG8YZNNc3H380ojIaziRetO1ENcsbGhD8PNWA8xt6Y/q1WvJoBVP4xQFs4iznxcmE8H
 /+Ba6zgnFWSVGzQN8GQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150044

--MyifRF9bK15x5gFK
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

These issues are reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

These are real issues reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the series on a Qualcomm rb3-gen2 board.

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

--MyifRF9bK15x5gFK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayEh7AAKCRA6cBh0uS2t
rJfbAQCWOl+GvxoszADAw8R2p3fNGrIntm5OuFko6p6KzBQErgEAilslxN+mpBYu
Np0vpf1qRcjHFxi4tmBRt8BKd4JGzQg=
=xCd9
-----END PGP SIGNATURE-----

--MyifRF9bK15x5gFK--
