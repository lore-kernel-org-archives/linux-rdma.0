Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183481;
	b=P4KvyJtS4mll+1sxBUfEzFo141C65hK+D6XDh4BXuLDd0Oy/mur8sygb6MTL7lMoglC+
	 Xd1ifsjoSM48JuVCgScXIak+xfCoPBU7UK1ZD9vJ3LmK+z9xyNOiua8aLe7mLonMwfAhD
	 JH3RaTQuxbhto8M7YtRuPw0rK0Z0N4Nhfr8sL2fU/j8a1WQI17dzR5poS160rmplGhASi
	 bwagzN32o5fWVkudFmeNbjkE8DXLVPNnAuwmTfoNYgq+m5qCbDyhtGg8eLmYdsxcp9HSa
	 BlBiMtBPWw9rZ6DxECSAuxeEyZAXGofOcTw+ShKsgWP/Jd6QCAh2TWHiZ7tB+uha5qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
	b=ayKwAe75B8bG/8jk8PfDbBeyuYPC5g3UK+WbuGsGFjNKh4RdiKO1IqokIQ55+nxaIr7P
	 SsBlvjoKmCOr7rjV6UmaW2hZ6tjOYEml6NIuYE+13GGTX2YB1JHtixgnqMtcUzsCqWg5c
	 ODrzuaT194JD5BMZiYRqFLEL0OCC0fN5B6k5NR6/wz6nftRG8jSYlFr1mkCQElNr+YzEF
	 jFjWymoaAdEm0pdysN01Rb03jWHl6owbuYgbfquKZ3FQqhdIqDnh6MqnBqljHqqS1A4lS
	 kgT1+PXdyoN7eVkOjYjWJAGN6wO+cPbFgQHLkCUHPHc34dGR1HCaI8Xikv/G7dc4MfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h9gsqcOh;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E51606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h9gsqcOh
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9213730b07eso201334106d6.1
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 19:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183479; x=1796788279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
        b=h9gsqcOhDJh7ZwV3cfrjl565IWjMftk0r39Wcu+fM4+IcMhv9mJ88IGokJ4j+TO8zP
         hh+c6k+wZluxz7WReW3Vpp7CTWmgFNJ2uwzNv7wyLVwPjSdgQ6gR932UiQ9kiIKzkbwp
         ZqvnY1gZJ9R46y5o6n04T41nPrp5gbOfO14fQhBwl4jwy+54GKxvgdfjZqkCHB2XY3cn
         HMBNPnIN7jZOdLRKX6nhdPyvkIVCBYDbKTtWJvAdIlU5/jA7zbbU8zgEATss3t4Qe2/o
         PPhQ6YBb4F/i7GUxlC8byoIW5VElMC3ySsnD2r5K4s/xSC8VUy4PNd2qa9ww/QclTDOb
         vFng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183479; x=1796788279;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eLhy6FsMdkLevuRO5Px0wiYU51C6vxnX60Q/knVJl7c=;
        b=sKiHpl9urMbmziMwGjHxxfYkFYWkHD+x3LwSVW/B+/gpEfMXyPm9SGCXzS8N9VSKkQ
         tqd7TBV867i5MIQhswwcCXaiQoO5jPF8TcSHKtTUTQbGiiqR0lTY2GgjZ6+E8hHlQaqj
         oTe0NkKQqaCQkUqxRSErXRYgVWG3jsf2aSBxKA7nwgAV67Ab4bsuIH8aRToyAbqh5HMf
         pYV3yb1cSfH5fwrXaOkRLCEWrIIfKydWktIuidnowa0XD7uP+hDhsGdjKRvJcbUOhvVP
         WZWmPAv69x/WqN/gBfbUsQShxfh9+BKSGPX1rqu2FrhFtbfgixTIdFzNGQtZEBYN8hTa
         7gBA==
X-Forwarded-Encrypted: i=1; AL+hErHx49KUKyFTgLgF1AXj2IY7gTbOIzVaZ45RspKqH3mKUA87GsufIiT3fnFYEisxUncGQ4DMuI5LKEPa@vger.kernel.org
X-Gm-Message-State: APuU4Z+s85RwGdl+Ig/yj4YIZ1iQ0OjGMQJDIE6omcU/O4kvOl11HTyo
	n/GFvQuMekmYz19CIYviu2kG2U4L30oMbHCidgDy94+Bea3kn+tT3G0K6M488aBiqUkbrdE3mqN
	8jhi4OFHkmA==
X-Received: from qvblf8.prod.google.com ([2002:a05:6214:2cc8:b0:921:7ce:84e0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:260f:b0:921:8733:b8c0
 with SMTP id 6a1803df08f44-9218733bb3dmr381145676d6.41.1796183479289; Tue, 01
 Dec 2026 19:51:19 -0800 (PST)
Date: Tue, 01 Dec 2026 22:51:18 -0500
In-Reply-To: <179573101472.3135.6016882066220406695@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125212032.243064-3-tariqt@nvidia.com> <179573101472.3135.6016882066220406695@kernel.org>
Message-ID: <willemb.265fe9434d38f@google.com>
Subject: Re: [PATCH net-next 2/2] net/mlx5: Add controller number for SF and
 ECVF phys_port_name
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com, 
	cjubran@nvidia.com, cmi@nvidia.com, gal@nvidia.com, kees+treewide@kernel.org, 
	leon@kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com, 
	moshe@nvidia.com, ohartoov@nvidia.com, parav@nvidia.com, saeedm@nvidia.com, 
	shayd@nvidia.com
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgNiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDUgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhlIGNvbnRyb2xsZXIgcHJlZml4IG9ubHkgcmVhY2hlcyBk
ZXZsaW5rIHBvcnRzIGNyZWF0ZWQgd2hpbGUNCj4gICAgdGhlIHNoYXJlZCBGREIgaXMgYWN0aXZl
LCBzbyBwaHlzX3BvcnRfbmFtZXMgY2FuIHN0aWxsIGNvbGxpZGUuDQo+IC0gW01lZGl1bV0gVGhl
IFNGLWFkZCB2YWxpZGF0b3JzIGRpc2FncmVlIG9uIHdoYXQgdGhlICdzZWxmIGNvbnRyb2xsZXIn
DQo+ICAgIGlzLg0KPiAtIFtNZWRpdW1dIExvY2FsIFNGcyBvbiB0aGUgbm9uLW1hc3RlciBsaW5r
IG5vdyBjYXJyeSBhIG5vbi16ZXJvDQo+ICAgIHNmLT5jb250cm9sbGVyIChwaHlzX3BvcnRfY251
bSwgdmlhIG1seDVfc2ZfZ2V0X3NlbGZfY29udHJvbGxlcigpIC0+4oCmDQo+IC0gW01lZGl1bV0g
Tm90aGluZyBzZXJpYWxpc2VzIGVzd19mdW5jcy0+cGh5c19wb3J0X2NudW0gYmV0d2VlbiBpdHMN
Cj4gICAgd3JpdGVycyBhbmQgdGhlIGRldmxpbmsgU0YgcG9ydF9uZXcgcmVhZGVycy4NCj4gLSBb
TWVkaXVtXSBtbHg1X2Vzd19zZl9jb250cm9sbGVyX3RvX3BmbnVtX3ZhbGlkKCkgbm93IGFjY2Vw
dHMgYW55DQo+ICAgIHNhdGVsbGl0ZSBQRiB3aG9zZSAoaG9zdF9udW1iZXIrMSwgcGZfbnVtKSBt
YXRjaGVzIHRoZSByZXF1ZXN0Lg0KPiAtIFtNZWRpdW1dIFRoZSBwYXRjaCBnaXZlcyB0aGUgc2Vs
ZiBQRiBjb250cm9sbGVyX251bSA9IFFVRVJZX1BGDQo+ICAgIGhvc3RfbnVtYmVyICsgMS4NCg0K
UGxlYXNlIHJlc3BvbmQgdG8gdGhlc2UgZmluZGluZ3MuDQo=
