Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215820;
	b=Q0JSZHKw9JdAwVoF7DD6fUhlapIR6hzvTwYDCjgVqb6fHtbl7rtvtY/5inmTtsjWUAv0
	 4I+hu7oBGsvE7F1EsZ4igdqwDVjqBzvjBE4p00edJHuDxg1WbdR6oZOOz9dTtb8oCaZFP
	 oPlu7PpmHdleoxcBXI7gszPh6WVccvTMGTh3wUYhD46WZVLsR/wvFt5PBI3WnQPKR2jDw
	 QotNfZeq6ojTkwhDA2ItcYEW1n/ui/o1kMfiJl//D1u+q46RBOGZ5aZ81UhBdGdulsSH0
	 +UwDZW7Ky1zL+Owq1IarMBXDJ1s/+0U2hF3fKeaxugMLB43grQgt4Z4Lw3KfbOubtuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YGgWiWqUCkNf54mE65Z3mEZU1Nr/9h7ys6a+ju76g6Q=;
	b=XyKj0qIQ9c9hZfN8de/wkg0ZZPpCaGLsz1N0ZKGH1+LqYDjyge0jthy8p5VE7A0QU3JT
	 DRCr0i321GNvKufLhAmhivtASlhpQ1oeabdBV/BIJpJg20ulKcun3/dww5JYq6ZnO6biO
	 DN8oUKKSyByjFSPuwIlbx9+7fGiRTxT2ZJdFHROZ6KbN44HZl/hsJs5PHYPndjZwdAs2M
	 FODfKT0YEzHi4YzqmKh0Nxt+rSuQTwS54GZRMzSWJbn6l/JI+71Gr9YiQKpLmkpAMQbl2
	 gspx5urGCBCJA9GjtjJMPfXgRYhuhvdjzLK7qRmHB/75m/DNz+SBoVDgk20J2lu03bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OgtsnAR1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4818F606A322;
	Wed,  2 Dec 2026 12:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4818F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OgtsnAR1
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AMwsF198978;
	Wed, 2 Dec 2026 12:49:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YGgWiW
	qUCkNf54mE65Z3mEZU1Nr/9h7ys6a+ju76g6Q=; b=OgtsnAR10SPFen3bY+tBBN
	QH+Xue+A3/5W+nu/kBzN9Ijho/xp74a1kY1gbQG8Yo6K1rPDr9mmlF8W8VyOhLJ3
	x5Aw747g1Dj7Y4sgKwqPKAKmwY1f41DCkJ3K2+g+/XS31bo2Qg89kQKWJSGWlyRP
	y5x5UFkON3g9rSVJzCvEnIrn0gDdTzbd9phXc/0KKQC6vwmKTeYdfNA71KBfrx+B
	vxn3Gr/bXN4o2/KTVjv2bzQcaxwXe8kjl54tY4D0Wv0NWyjPMK8Yyju2w2xZIcWq
	Y6Q/G1VsxCY2NX0f0WQ5z25is6Z0ZHQhWgK/dO8t9oK/fp3WYiIhpnXXJNeLvoEg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mckhxva-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:49:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BWXSw2799591;
	Wed, 2 Dec 2026 12:49:56 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w51nh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 12:49:56 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2Cnqnb53084558
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 12:49:52 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C848F20049;
	Wed,  2 Dec 2026 12:49:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3BEFB20040;
	Wed,  2 Dec 2026 12:49:52 +0000 (GMT)
Received: from [9.111.163.220] (unknown [9.111.163.220])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 12:49:52 +0000 (GMT)
Message-ID: <16969941-ef6f-4929-ade6-c3315017d8e0@linux.ibm.com>
Date: Wed, 2 Dec 2026 13:49:52 +0100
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
Subject: Re: [PATCH net v3 0/2] net/smc: do not reuse the DMB of a nocopy
 device
To: hexlabsecurity@proton.me, Jakub Kicinski <kuba@kernel.org>,
        "D. Wythe" <alibuda@linux.alibaba.com>,
        Mahanta Jambigi <mjambigi@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Sidraya Jayagond <sidraya@linux.ibm.com>,
        Paolo Abeni <pabeni@redhat.com>, Eric Dumazet <edumazet@kernel.org>,
        Dust Li <dust.li@linux.alibaba.com>
Cc: Hidayath Khan <hidayath@linux.ibm.com>, Simon Horman <horms@kernel.org>,
        Julian Ruess <julianr@linux.ibm.com>, netdev@vger.kernel.org,
        linux-s390@vger.kernel.org, Wenjia Zhang <wenjia@linux.ibm.com>,
        linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>
References: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
Content-Language: en-US
From: Alexandra Winter <wintera@linux.ibm.com>
In-Reply-To: <20261128-b4-disp-2c190c90-v3-0-c566f64196c8@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX357qE5k4XpSM
 5UUwjhRQFLdt1lXTVvwmm25EggFdWE9RfXXresHTCwijxY2SlhksX6gNPc6nqF2OQmJc8y4H4o/
 6/9i8NR7ZAm4SMfcSCU1OUGA7OnePFI=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b1013f5 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=R1lugKwx1Gr7YwjEsuIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MCBTYWx0ZWRfX+jJieMjbHdU6
 f5LhEgS+xWXtE4S7NjR5vvbEZUt3ZTd/vmhOOw6qHix32nNhNgmcNq66PN+MAFdsxwfqwnctf71
 fLwMHDTgfkAxC78bpcssYJ6/zDXm5ROyvLJTvfjxM1J/1kod2E8b7XsmFNWB24eLsifGtEgBpQq
 vYNEL/bQng0uWTT3LLATyVjqKh5vw5qYxn+w06cXhNur09XWJvguZyHebQdXlN0RpiXHXEIBrQH
 hNWXBW0/PINSrKVW641x4H+x+L+Fl3KrW9BV3Wj5o/ReDPR2m96nHz+QL6wf7P6bQbDS9a3i6xl
 BShXiKdf1kM+floZqTqOcBzjHaAjK/+LpwjD3CmfOeNWE0//uZQcLyVL4a08a/8ApfMyRv9Bl9F
 eq1OJ97ebldRk4Rec7m+XiOhopvjNn6FsFNGgZc8Bkff486KfYzclpL3MOqyODarfR6N4fcEZyO
 +IWy7PUFOpbzdXN4QyA==
X-Proofpoint-GUID: gsn5H8bH-MA7v6drTov1uXAbjj4K3ebO
X-Proofpoint-ORIG-GUID: 47MA1XizfMZSp3MW7ZHcnO4lvut6hr2n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020050



On 28.11.26 16:05, Bryam Vargas via B4 Relay wrote:
> - No ISM paragraph in the cover: the series does not touch ISM.

Thanks for pointing out in your v2 reply that 2/2 is `about a DMB that
is not unregistered`. [1]
Looking at 2/2 I think it actually affects ISM connections as well. I
have commented on v3 2/2

Link:
https://lore.kernel.org/netdev/20261128151356.1410299-1-hexlabsecurity@proton.me/
[1]

