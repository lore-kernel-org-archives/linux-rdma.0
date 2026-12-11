Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001808;
	b=YCVQ/+II+M2j5qbEawT5JrJB6+t7NiGOpTjl2r0nZQn2ZSDDbCAhGxVlIACTEnneGd9w
	 DBZO8wl4I9NiNyZMiANGPxuQ6yAAZbKUzphepfIOqrj+Ll/WCY7aOxqDyHiI9VxjxlyM0
	 +RJUazoG14+go9JFvbjU0m8lWLp/Maq/7LeUgxTSE7ce3JXz7ZpJ8cspvUVnf859YvpWC
	 +wUQkL179YIOWlalINeCFcGJzlI+eIRe8gyk3kwhu4Rb4H/WP+BdQT+QoLHuQ8V30R9mI
	 1jme+Iv/qcVi34zpTt3SFfk4a59enbmGHWjL+m+U3Ycu6eznD0nDsvp9VuiNzdsCNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uE3Z8BGyrlPH2l1t3JWm//QNI5qpSWqZ41Atcx+ZoCs=;
	b=j+VP4QT3i8ppsWBwlJLTMCuvutDbLrEoVIgj7f3nSNnBwx99LbHHOHnZgUhz+4WBuXqu
	 eKGeDlBysiD8YT26J6J+YEpFRLaz+8ptdNvsbflFIz7HpDIcenLSxyeyd9J1DeZ5DdhZ2
	 U8TqEEEeDYWMc8AjrsNiggMBovJXUcGA4bPy1yRHcXalCPswXDrW6AKQRVp9+30/d2L/H
	 btBmru1GaUJ2rAnjJvOONYC8b+rCiJRXhmUxebdUbHM5/hzrvkim28e3mY47G7hAylPqx
	 WWHgEq4+wchjANdfu5OCsPDFkjh9Fc9TD+Q1A70+HQjH85fUt0foP5+e6n98BUj5BkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ah9X8NWf;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB716606A329;
	Fri, 11 Dec 2026 15:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB716606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ah9X8NWf
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF0Fs5400433;
	Fri, 11 Dec 2026 15:10:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=uE3Z8B
	GyrlPH2l1t3JWm//QNI5qpSWqZ41Atcx+ZoCs=; b=ah9X8NWfIlUXB9oCBvQUTO
	Bvjm7PHrvF/okPxIYmjchQZDMdzRuDAykj9HVoLcEU65HZ4yViT2fFQXW724pzQr
	qUz2a66Awf6iBI3nbhfFRo6sR5SvtIBREqo3qNYZ32k/wyNu3k9CFdvauiqtB6tb
	MDYck1PVs3gXu25r5NeJ7iC734MkgGzgjH1mlq/O4+RYbWILi1CxcmQslddNb7do
	Ov3wiE1wV2blAhHd51uj6gcy2tI7I0R87Se57ZWsk6rOjHr1W2+MIPXbfXEgvhY+
	Pdzb4WfiUWZQi+/tg3w2vHkvKwTrgGSA0LHMWEHf+gtMgWGPi2rT+MJ55taAPD2A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy84a84-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 15:10:00 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBF4Suq1768392;
	Fri, 11 Dec 2026 15:09:59 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuyb63-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 15:09:59 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBF9xke32178722
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 15:09:59 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 24A2F58055;
	Fri, 11 Dec 2026 15:09:59 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EACAD58043;
	Fri, 11 Dec 2026 15:09:51 +0000 (GMT)
Received: from [9.43.68.40] (unknown [9.43.68.40])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 15:09:50 +0000 (GMT)
Message-ID: <6cdb36ca-9aee-4413-9129-21b4c80e6af0@linux.ibm.com>
Date: Fri, 11 Dec 2026 20:39:46 +0530
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] net/iucv: don't linger when no task waits for the
 close
To: Christian Brauner <brauner@kernel.org>,
        Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
        Kuniyuki Iwashima <kuniyu@google.com>,
        "David S. Miller"
 <davem@davemloft.net>,
        Al Viro <viro@zeniv.linux.org.uk>, netdev@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-rdma@vger.kernel.org,
        linux-s390@vger.kernel.org, virtualization@lists.linux.dev,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
 <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261209-work-net-linger-v1-5-d45eef1440b2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX6k8A43sC8Eo4
 ngDzZz4B+Q+mSUEu7xwj0PyujN09wN4tSFoK7YjajhTJZzcAq7zEKXWL1+wPn0/8vD0EjE5nf2n
 LdnVvvQyc8C3IclXzuVaSYAT9WSCEVQ44mHR0evDx4M/QVVx2CbwdWIdNFuPlYNm1YMeeu/7xYJ
 2G0STm5WIh7+wTN1+YQPvvxCzBafR6Jj/gSQhiEE45jzBKJUj355GP/aT6JpT1CoPhuX0f40FlW
 spgqDLnR+2UT86qiyaOXj+dDDO1HG78Wf7zZER2zgTjv+O8tPb/ysiR0k4xbul5GzDMiTpv+VBe
 OD67/tFU2HriZubqrkk6kvTPSxQyEJX97YD/emvtHEiu+YDSUQDXDy7TyYMrXve9gLpN7APY65N
 JAzPoivly2aYDhtkwEHxoBxm95CuKcxXk0qJKw2eL0/BvGiBhpKDlbm99mXsWlJcXEihvPOLmas
 HFKwVJQY/oTYHc4/HJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX+cr0jkyJ8zfc
 MC/l1dqwm4+VlKhMrWszQrqKsjhvWgmij9Fkd73gAy4WDEinP/yn5CajbfvoyANC2ywONqQ0pnI
 I4EuRRkB2G4CymehISxxmg+iAnwwops=
X-Proofpoint-GUID: o1qpcoLLVZ9llgjp_6yWCvVRibxXXy34
X-Proofpoint-ORIG-GUID: CXKa7fa3OqXQgS4kkYXbEVsQ0ympIjeo
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1c1248 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=7_M0U0U6rzXY7IffOkgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1011 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059


On 10/12/26 4:17 am, Christian Brauner wrote:
> With SO_LINGER __iucv_sock_close() waits for the linger time instead of
> IUCV_DISCONN_TIMEOUT for the skbs that are still in transmission. Unlike
> the other protocols it does that for an exiting task as well and no
> signal can end that wait anymore. It also does it for a kernel thread
> that drops the last reference to the socket, e.g., the delayed_fput()
> work, which can't release any other file meanwhile. Nobody waits for the
> close in either case.
>
> Use sock_close_has_waiter() and don't wait longer than
> IUCV_DISCONN_TIMEOUT then, like for a socket without SO_LINGER.
>
> Found by reading the release functions of the other protocols. This
> wasn't triggered and the patch is only compile tested for s390.
Hi Christian,

Thanks for covering af_iucv. The fix looks right to me.

I agree with the point the AI review raised on 5/6.

I will test it on z/VM (classic transport; it does not reproduce on
HiperSockets) next week and follow up with results and a review.

Thanks,
Hidayath
>
> Fixes: eac3731bd04c ("[S390]: Add AF_IUCV socket support")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>   net/iucv/af_iucv.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/net/iucv/af_iucv.c b/net/iucv/af_iucv.c
> index ce13fe3c85b5..9ff7d73312f2 100644
> --- a/net/iucv/af_iucv.c
> +++ b/net/iucv/af_iucv.c
> @@ -428,6 +428,8 @@ static void __iucv_sock_close(struct sock *sk)
>   				timeo = sk->sk_lingertime;
>   			else
>   				timeo = IUCV_DISCONN_TIMEOUT;
> +			if (!sock_close_has_waiter())
> +				timeo = min(timeo, IUCV_DISCONN_TIMEOUT);
>   			iucv_sock_wait(sk,
>   					iucv_sock_in_state(sk, IUCV_CLOSED, 0),
>   					timeo);
>
