Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770248;
	b=tsFNxYHlr2VZ9gMKgmoVQRnf6TmSHF8HT4Xz2ycVanyXF16aEyfiF80fdzXkhVhPQOMw
	 KM2yGmBi/4ABZQQkqptY7l3xWUZ1pN9eIP8y8/6c8uvvxnEey0gaVchIpNRm4XTT3fH07
	 zqviLwWFgmM8mKPKUFhMa+lz1kQ4TgKmFkxr8lZJuQMI9od5Lgf2YY0PRO2Ws+sl5J86R
	 R36/27DB4NrqhpnYaegl07WcuEMDE5zT6UGiUz+8KSj/vEVJMYOAMJgj4V5CXzTNT3MlY
	 Dn/Qxyzi485wzJjH+NE0u5bIIn2Qkmzxj/RRq7BuioeonhUYV7zoluQ9T4zhA7Kd6Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=+cGitJzU5hQnZVfIL/z23SLCp6bMiXCBMwPF8HZyBgg=;
	b=WZhJ8FlEt8ee4AAQgyNEqd6Kvo2Hdn6pSm3aeScIYjI4zZm0pERVGJqIr6B8l0BayCjJ
	 Gts6eMcDODgfGoqR6RAQn4pDJQ/ZZOUOVgGP34yPbssjkTadH/WyGCA5P5kMgOQwPJhtU
	 mApUhF+6NXfAPuEY64Slon3hlQ/i89TYCrO/JUnbqrqBhJKwo353ooUBy2IzKGLLJv7TI
	 Oy/TDP6ZyZq9EuufXnwQasac16z8Ux6LCAYg1aIpNfUuRQuSPl+RPVsellz9G5l128ZHO
	 pE2nVf+CSUg8+MtLW0aRhs4C1Y442gMw5wUj7Fg5HqF4koR3+PJ0g9yuY+PoD0rN9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Np8du9hD;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E07606A31D;
	Tue,  8 Dec 2026 22:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Np8du9hD
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8MldgP847385;
	Tue, 8 Dec 2026 14:50:34 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=+cGitJzU5hQ
	nZVfIL/z23SLCp6bMiXCBMwPF8HZyBgg=; b=Np8du9hDi5P5FPC2bLZF0FFEOzg
	wWQaRxxtuf1OixR3fEng62EUkSSJfCR62vLbSyjPp4QDK1wcJ1PUtKbmtOqlrntH
	umMEQabC3G/jK5wMP/zMKJrHDuDNywPjF4vSawTApsZET6p7MtwqhowgKCxiOQES
	Vav4RglhCsRe6v92MDPlBr4wxFijlQdrGz2yXVCYvU6nEVtAyuv+72MgRNGhZu2U
	riiV5RU2fy+xeppLEoDd7QmhZPuodnDGrGcUrcF+FlId26cVKDvMyQICqYryZwJ0
	td+wEvizF40Otx7eeBGRRo5kucHBYZE1Y1zo+z9Asp1ESlAeF0mP6KZ3fkw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jeehgnm0v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 08 Dec 2026 14:50:33 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Tue, 8 Dec
 2026 22:50:20 +0000
Date: Tue, 8 Dec 2026 14:50:20 -0800
From: Todd Freed <toddfreed@meta.com>
To: Daniel Zahka <daniel.zahka@gmail.com>
CC: <patchwork-bot+netdevbpf@kernel.org>, <netdev@vger.kernel.org>,
        <davem@davemloft.net>, <andrew+netdev@lunn.ch>, <bjorn@kernel.org>,
        <borisp@nvidia.com>, <cratiu@nvidia.com>, <dsahern@kernel.org>,
        <dtatulea@nvidia.com>, <edumazet@kernel.org>, <idosch@nvidia.com>,
        <kuba@kernel.org>, <john.fastabend@gmail.com>, <leon@kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <linux-rdma@vger.kernel.org>, <mbloch@nvidia.com>, <pabeni@redhat.com>,
        <raeds@nvidia.com>, <rrameshbabu@nvidia.com>, <sd@queasysnail.net>,
        <saeedm@nvidia.com>, <shuah@kernel.org>, <horms@kernel.org>,
        <tariqt@nvidia.com>, <weiwan@google.com>,
        <willemdebruijn.kernel@gmail.com>
Subject: Re: [PATCH net v7 0/9] psp, tls: don't send offloaded contents in
 cleartext
Message-ID: <axiJrI6liK5j3erj@devvm71050.cco0.facebook.com>
References: <20261124010601.3995693-1-toddfreed@meta.com>
 <179668620791.338576.11891146013429988185.git-patchwork-notify@kernel.org>
 <DNFEMH96QA20.K1JGIG413420@gmail.com>
 <CADh2yMwgZwed8FCHKJJyf-w=zpu-JYbXkvUtD+gu=Damh1t0kQ@mail.gmail.com>
 <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <DNFKWNVUALC1.3EI4SK8S4ODWK@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MyBTYWx0ZWRfX9dqZiYySUCMz
 IRfqAgHx+xRNYDUGb/hHE/dKvJ3MsHk80iCRL9GcIysqI08RREo5g1cLqOsyXIOIHQcOAkyQxKN
 lLrCIQQrMyR0wa64w1cXr3U98efis6c=
X-Authority-Analysis: v=2.4 cv=Vapir1p9 c=1 sm=1 tr=0 ts=6b1889b9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22 a=eCL691sO_mA3zyWXniIA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: -PbKaRfc_5-nD9idhHGrRTaSyZoO8CNU
X-Proofpoint-ORIG-GUID: -PbKaRfc_5-nD9idhHGrRTaSyZoO8CNU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MyBTYWx0ZWRfX2JLn+RK305wJ
 pxLg+15wHOJeiB9B5sezFkJjCQEqs5MOZqK1Kt492JdBh5DeejCaxv/hn/99nKH1Kvz5AP543pX
 Uervgtd37SZF9WwTkQX44RF9Ui6n+49rqklVmucoSeqM0DNzB8e6NF4a7lXPM2XRxT1r2x9jtyR
 caqJoKye0ZOTvx8lnkNN75imvdKvHYlssC4AyAKmfQklCAKnK9TJchOagF17ElgdSxEBBZ0Pzgc
 bM3A1rNwHoNa1l57FivCo6LfwC0m+G/kd0a9tSh6/WKAljRTxQqQYVZcHmAw4A03zwi4DrB+U0p
 QdSIip8H7u22vR0yISPoNFfFtDki8lG2YyqtDrHzdWhlAl//DegDv6V3ss97q6l1nzbHnRAdMYb
 PViKfJKT90hCXueSl1Dpo+X2pZ2Wtxm75U+7pjMeBAsNRgOtFbcBJEH31nbLEM++UuQMc6Wfaxy
 jg0I3Ohn1mKFUG5VpqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01

On Tue, Dec 08, 2026 at 13:56, Daniel Zahka wrote:
> > The drop isn't intended as uAPI. ip6 extension headers support can
> 
> My interpretation of the selftest patch is that it is asserting this as
> part of the uapi now.
> 
> > still be added in net-next. The selftest(s) would be changed to check
> > sent-encrypted instead of not-sent.

hmm. Is there some change I should make?

To my way of thinking, the tests exist to verify that actual behavior
matches expected behavior. That would be accurate in this case. It's
natural that a future behavior change would entail changing selftests,
no?

-Todd
