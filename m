Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537907;
	b=4DX/FQXVEGyTjF539Cyl8vk73Q0xhRU3PtMTPRX4HWlAuq32ww4/C1FWaVJwWtoAw7OO
	 NrpEe2XSN6UKnY/UtddCnGUz+YOqCn5We6tYFFiHUcGpbvgMlIVoQqKcjt5XEdqw0TSYk
	 Y5b04xI0JrpLDe1upnNL79O1qTxiu0Y5oG2SCd6R1SUw8JM8PK7Ihdwrdb35DM486QNq2
	 w4GV3Pb9YOtk0TcwQeY+Hh5ob9mGE3ZK2sbmNbGbKdjQcipYMXjlRJrjZdr0xV2334FHc
	 0GPpDhN4d/XsqtkAWc0hqWqoieuLJZxyrUsd8zv5D9LStgsZSkb/+DANWmxVJI1t4Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537907;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pPiTPR8YbsWBfC+8LsKTd88r4HrzOOUGHf5hHdpTats=;
	b=DvCH4L/hCzUEGcaHnNhfPF7Bel4X1K1EFHwOp/dRkkdC22aBfA/MsRncLdzthyk/bezb
	 L/V3gq+PZ/9KdjtfQUVzZuzy8mTOp4YCHjUwKJlLTIHsPb21i3743V0Mmr7kTLRpaEKaY
	 UKMCQYlbrgEthevgipQD71Oak29E90vnLPo6X9Ut057XI/+o5VQj2rtVLw3K74MFZytFZ
	 r12rQEdn02OLAJAapzuBMPDcKTosyHWQJ5bBjK5+WvFjTQs22Xd1jdLyjs0BJNeMYz5i8
	 owWOscP9sl8aExQ0FBr+MLNIgSZvNsFptyQNgOXPDyFl57qKfnjS5QERiSKU2pzcXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LFrwM4Uo;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785CE606A31F;
	Tue, 29 Dec 2026 09:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LFrwM4Uo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798537903; bh=pPiTPR8YbsWBfC+8LsKTd88r4HrzOOUGHf5hHdpTats=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LFrwM4Uo6P58KrsEK9SdW9YVx/feGlMuh5AobhE9JY0cuok93QtsikYtjJ6Y2YwgQ
	 tnDAF+Bq8lygyaamPf8ZGEuE6wwg1Rg0pV2w7W6HpngISth8Ogqdx57lQz9heYR2uS
	 Dqys0HSgSrkjqjTdqO8xsDHbF7IwQ5jXrz78zA+SOxdxFOWFO2szbTmSXwdz8m3mdK
	 OxaES1cThakKuz/LpOQxVue4E/Vmzp/uEyueoLCzqYdH0BEJLCOT0Nazz5umfrqx4v
	 Y2cLjjB08ZVmc+mY84MxhYWa6z9LYWQrYIhjQKSTIvXXjxzl3mcphrvmdYxl19H9Md
	 9n4ZEoizC3mXg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id E862844C0236;
	Tue, 29 Dec 2026 10:51:41 +0100 (CET)
Message-ID: <dbf1c70a-e2ce-4bbd-b8c5-46debb120ab2@corp.free.fr>
Date: Tue, 29 Dec 2026 10:51:40 +0100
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
Subject: Re: [PATCH net v3 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Boris Pismenny <borisp@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
 Willem de Bruijn <willemb@google.com>, Jarod Wilson <jarod@redhat.com>,
 Jay Vosburgh <jv@jvosburgh.net>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261228143421.2496980-1-acassen@corp.free.fr>
 <20261228143421.2496980-2-acassen@corp.free.fr>
 <a532391e-c7d1-4faa-abc2-92b84e189324@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <a532391e-c7d1-4faa-abc2-92b84e189324@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/26 08:47, Jianbo Liu wrote:
> So I think we should check accel->ipsec.xo here.

agreed... will adapt


thanks,
