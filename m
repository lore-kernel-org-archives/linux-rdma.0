Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538429;
	b=r7ckLGGO3E128W1JNGeScF9DALDLR26rBPbmUVrXC9odUC97i0eItCE/NNZBIZ7I+pT4
	 VowrQwnr7VB5hniePuZdTIE8Q54uYo8xODy0aqzz8dwqmjaIKmAdzcTRON04EV+RxlxTU
	 RPE0XoBX31xDRDItrAGWaVgoTu5/TveUNKUI5xcVq7FZvN0OhjNPGUKEEJUZI+H/9UHID
	 /7EgCJI/2dJUcvQfVlDuY1DXA6UDnE9IxziPrHVJKZu2Z1ajRX7zHXwZj20h6C8uHJykB
	 H7zjEDf3xfsRvm3xWhldCkSd1szB5xZr61Rw1wszW0MBecCABQ+XNTaJXdAJ6+OTAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538429;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xa6VRYQv/pBqIemLxTKm57UAGeBLaXHtfNDp12+sopI=;
	b=2TI28eHN4TXNl9KrDajmmi9jddP+QvWTbn9LR6AzCRYY1Xq7bzUrH4lPBBA6rvBgBUgw
	 zMChl3mx0wTAG9+k4LjDIOV6zHaqfQPrVdOkqVk0o82GRrTG5ZdcTbTEBGQPqdC+GkxlZ
	 dkGu+JVmXl3iIuERwfu4s1hMSuicARvG+cRCAH8XLq6niY856Q5kDhi0PvIU4iDTmYO+z
	 1hfsjj6lwKk/bDu5XN0a+i4pa+8zJ+pXBbLhP7tfzXKtXPzEHOsYfmTfq9GvJuj6C0FQn
	 HuzZtB/sZionm2nJV71C55NiZWLBnfZrt4HtrHMTmSKHjJPQ203RkXrngwIvv6GGRQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=E+dADHbV;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621C0606A31F;
	Tue, 29 Dec 2026 10:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=E+dADHbV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798538426; bh=qXIXOICLPA036SBfJgLktIkGBDZf0qz8aG80zSO57kI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=E+dADHbV1GBryo3Xa2rhWjCkuX6cHR+zCLs+hRZgpvkqdpKasKkk/VIuoHup1loUL
	 Q090aSMlybpC5UbjCqP2DI8+bXDdOz3VO6f9DyWLjTCaHzUyNLnPsyzAt/BKyCXIMn
	 DEsG2E9vyqTHDJR8j8y4Vj8LKa8JYJcchnQvFNCEjzNvhuy89RXhTjNc831ro3JkBn
	 /oIkVNYIhKswbXCOhh+6p+1bNhYETQ/ZeYJEf9KOYe91LoUlw8gz4TsMvziv8MKKO3
	 xocN5Eie2Ny31dOcKCAsHPHV6JbF0vWInjUNeWl3V/mrlfkPqXUgdQ+kiz70dJUto8
	 MMt0d5aahZ0Cg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 21C3944C0D19;
	Tue, 29 Dec 2026 11:00:25 +0100 (CET)
Message-ID: <a19c3acf-a00d-4be5-8d81-ab89255c07b8@corp.free.fr>
Date: Tue, 29 Dec 2026 11:00:24 +0100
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
Subject: Re: [PATCH net v3 2/2] net/mlx5e: IPsec, fix oops on xmit with the SA
 of another device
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
 <20261228143421.2496980-3-acassen@corp.free.fr>
 <150cadbf-a9c4-4639-9a67-6dd62c6cc87e@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <150cadbf-a9c4-4639-9a67-6dd62c6cc87e@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jianbo,

On 12/29/26 09:06, Jianbo Liu wrote:
 > But with the proposed XFRM fix, do we still need this patch?

not needed with XFRM fix (drop packet before the driver reads the SA 
handle...), will drop it in v4

maybe/probably a small window stays during a bonding failover. Bonding 
free the SA entry without waiting for a packet that the driver is 
sending. Patch 4 of Sasha's set [1] adds this wait.

I will post the XFRM fix on its own to the ipsec tree, cc:ing you.

[1] 
https://lore.kernel.org/netdev/20261225031758.2043429-4-sashal@kernel.org/

pw-bot: cr

