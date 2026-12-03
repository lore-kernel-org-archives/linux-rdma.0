Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323231;
	b=rKHugWYZo22zlmlWv05HNPLJdu8aI512ZV5/9PCVFrNCKwYcWWujTAlclkGM39b0fL1t
	 tUzHZzfpOjgcFDg3UD3h/LjcLbmtQaM67KGDm7hpw+OJMEtDQ7b27W3cGA4yTqcYlk3CF
	 iX/u69/HFV7yIMt8kL46NGdM7AfL3wXz6y02UYlfwYL2JVmek5uGoKbTocgpdO968volt
	 502qcXTCkah6+AgcsG6lrdWFU+Xete0B33FkYoUyK877OmV7YQDN+YX0+OwXJKNlwNfsZ
	 KuLFSs2v+ixKYgVRHGcKEW5uXNwWe7x+wv56B+gTO7m+whvcxVxduMOfEc2KjjPyDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323231;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZefqWG7/N7fkuwU/omURsmkKbjRGc0QK2RLbpk/fJVI=;
	b=fWL+yh5CnxDGysp+ufHt09Q2A4ZBe0G7wpH5vwOrmnWEpuR7c4crCrr25+FTk8Aa9X7i
	 3R9dj2BMAxGlcnIPPtBHZC/wikXOmAmAGUIW5wMFjJnOFlnsHs9TeUnLj1IBtOpchQZ86
	 wNp8HBbLYMYFMX5U19RLQTzIqmV2/lBZ1O7RFGk5OK6Jd6az3+K8LvMeuInY4SfvgdIOH
	 ZPlH3NXhN9y8W5JoEsu/tZ5n/NIPySQ+xypOyf5YcsSHxbw0B/JE43PNTfzM22CDifr1r
	 w7/Y+HEvpqlLbyHzTnHGWKSQGWRYZfsSsj1xGPj6i9E2QEZvcWZoRxLhgcDtbtB4Jqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=1niG0W1y;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AA9606A322;
	Thu,  3 Dec 2026 18:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AA9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=1niG0W1y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=ZefqWG7/N7fkuwU/omURsmkKbjRGc0QK2RLbpk/fJVI=; b=1niG0W1ycCs299hzgXgQSzlybM
	rvuwyercXhuMfDHGe1iOAAK1szZLcSyYzjJan36+4ozKozezrRe5VEUp2tyjjiM53+XZGbRn7nvlO
	fzgq1sLK2mr5OMjIn7l4OeNFvSZb+hOpmjXT/IqFG+X4tEGcyLzqWs8Yu4mHftQTPnthVKnP0ZUbt
	zYOin2Z9RO61nJZ0F4u3IYaidquWCLWSGmrvR+wlWu0h9miapeb59u8qB85CoJQX/XafHHPV08+gV
	k2cHBNiTVVqjPE7tP/5O8YhFqOx44VqXCYpWd5xZtGudu9UjEUK1616c/ERkIwXg3KbD7yMMtWwli
	4bpKCya9+hC+61kAiz/E52FX+I4pW0i+d1g49XWaXSChJesl2jfTAqk2rYLah8zEzXA2Nze+aRScJ
	bINmK9z6n/GSvwUDkqPRzyWo8YpOx0qUOvqsbLdPjzVqdzqM1y8m1DAvr+l3+vl4huWZ+o/U+FEGe
	GRaf1eZ2xl59ujLPJDFYwtRt;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xZBjF-000000006o0-3vAi;
	Thu, 03 Dec 2026 18:40:26 +0000
Message-ID: <54e6bf73-239a-47e7-8f90-372b761e24b8@samba.org>
Date: Thu, 3 Dec 2026 19:40:24 +0100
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
Subject: Re: [PATCH net-next 2/3] net/mlx5: support the enable_rdma devlink
 param in runtime cmode
To: Shay Drori <shayd@nvidia.com>, netdev@vger.kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 linux-rdma@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-doc@vger.kernel.org
References: <cover.1796076486.git.metze@samba.org>
 <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
 <313d066f-b375-4b21-ac30-bfd26bf602d8@nvidia.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <313d066f-b375-4b21-ac30-bfd26bf602d8@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Shay,

 > This isn't the case here. The RDMA function is an auxiliary device,
 > and its driver can already be unbound per function via sysfs, leaving
 > the netdev alone:
 >
 >   echo mlx5_core.rdma.0 > /sys/bus/auxiliary/drivers/mlx5_ib.rdma/unbind
 >
 > is there some special reason to add a devlink runtime knob that
 > duplicates auxiliary driver core bind/unbind?

Yes, a manual unbind doesn't stay in place. mlx5_detach_device() deletes
an RDMA auxiliary device whose driver was unbound through sysfs:

         /* Auxiliary driver was unbind manually through sysfs */
         if (!adev->dev.driver)
                 goto skip_suspend;
...
skip_suspend:
         del_adev(&priv->adev[i]->adev);

and mlx5_attach_device() adds it again, so after a health recovery
mlx5_ib binds again and enables the RoCE state of the NIC vport again.
The same happens when mlx5_ib is loaded again, as the driver core
probes the unbound device.

I tried it on a ConnectX port (fw 28.48.1000):

   - after the unbind above, "rmmod mlx5_ib; modprobe mlx5_ib" binds
     mlx5_core.rdma.1 again and the RDMA device is back.

   - after the unbind, "echo 1 > /sys/bus/pci/devices/<bdf>/reset"
     runs the health recovery and mlx5_core.rdma.1 is bound again.

   - with "devlink dev param set ... name enable_rdma value false cmode
     runtime" mlx5_core.rdma.1 is gone and stays gone across both, until
     it's set to true again.

When siw or rxe runs on that port instead, the hardware takes the
RoCEv2 packets away from rxe again without any notice. Turning off
drivers_autoprobe of the auxiliary bus would avoid the rebinding, but
for all auxiliary devices of the system, which then all need to be
bound by hand.

The other reason is that enable_rdma is already the generic devlink
param for this, also for mlx5 in driverinit cmode, and the series adds
the runtime cmode for cxgb4 and ice as well. cxgb4 has no auxiliary
device per function, its RDMA part is one ULD per adapter, so there's
no unbind there. With the param the same command works for all of
them, and "devlink dev param show" tells whether RDMA is enabled,
while after an unbind it still says true.

Sashiko found some problems in the mlx5 patch with RoCE LAG, the
multiport master and the locking against the LAG work, I'll fix them
in v2.

Thanks!
metze
