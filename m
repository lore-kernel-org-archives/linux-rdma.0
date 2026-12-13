Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=134.147.53.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194276;
	b=iw0/ILorBqe3+iVgPhCNObt/28K02A8Mw0tYqPkgUWJGmhfZPQvyO9egXJ0z5a7szdyq
	 OJkJG8sib7XeZ1aUJE+hQCg7BTG5yeXeODwQ2vQTbYzlwlBClkIVlM0+sari1dBrWDHK3
	 1idv8jjjkdSw76XyBvXv4TBiq1aFYz4Xf/5IjSyl5GgXKrYXIvVZbqhz4h0cxFFhly1CB
	 N450BcW+LruEt5QuS5lvIDtqqXU5nXqJKHb9c/mjym4vutZ/Tv6vTBHr5EEb+XdXS+w7p
	 Lq4Fc/Oe6MaO1MWdMj8UZRAtMcV9/PsALfKfVuQjlsX9gjhaQSMJb5Ife7nzrvdZb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Envelope-Sender:
	 X-RUB-Notes:Received:X-Virus-Status:X-Virus-Scanned:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:Content-Type:Content-ID:Content-Transfer-Encoding:
	 MIME-Version;
	bh=taodEtf1lEVc6J0vfHdzDP1ssQCeFpayTpzJzdGd9pw=;
	b=fQJ9GAtZlOfQXkojKXkPoZuZscmSdlxkqhYySk2feB0I1KS6C9DmjMULJuFOjydr77FH
	 w7nPjd0VeNfbQbBMKMsQsswBPl4Geo8egVWgyjXG6R8kX/2yvnAXRbEuM+tZhlvgtEar2
	 m8DVA9mq36QMnTLoL5vrSJI9fwHZgedzozJav8rTA9rIcITGu8uSHnIBGWs7DhcJ4QHXd
	 82SLmjzkMKeDawpFkDjDoqc7LK9ljHMSjgNa6689HOpZPtGiZGGStCAbaafe03FmYqiPq
	 eDj5JwQ310wdiFhS1sxQk8WNvYYO0Oad3DQgzBB/BDFwWljoZXDZGPrr++v+ai1f5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ruhr-uni-bochum.de;
	spf=pass smtp.mailfrom=ruhr-uni-bochum.de;
	dkim=pass header.d=ruhr-uni-bochum.de header.i=@ruhr-uni-bochum.de header.a=rsa-sha256 header.s=mail-2024 header.b=P85hQyc2;
	arc=none smtp.remote-ip=134.147.53.149
Received: from out1.mail.ruhr-uni-bochum.de (out1.mail.ruhr-uni-bochum.de [134.147.53.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8393606A327
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 20:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8393606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ruhr-uni-bochum.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ruhr-uni-bochum.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ruhr-uni-bochum.de header.i=@ruhr-uni-bochum.de header.a=rsa-sha256 header.s=mail-2024 header.b=P85hQyc2
Received: from mx1.mail.ruhr-uni-bochum.de (localhost [127.0.0.1])
	by out1.mail.ruhr-uni-bochum.de (Postfix mo-ext) with ESMTP id 4jnZr73Cqbz8SMC;
	Sun, 13 Dec 2026 21:37:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ruhr-uni-bochum.de;
	s=mail-2024; t=1797194263;
	bh=taodEtf1lEVc6J0vfHdzDP1ssQCeFpayTpzJzdGd9pw=;
	h=From:To:CC:Subject:Date:From;
	b=P85hQyc26uhe9YwR1EN59Dr5b0ZHSxvNOSZl5FhkgKxojw8tU+btFFSfplcUFlWtM
	 zaWCO+EqoZsg3Y+1aeowQbug88OOYEWU7DoDZXFlsv+TLuF8vF03Xa2TasFD8kLzGX
	 mPOnLvCFW3CiMyjKLgj6CDg1ONFMYJ8UXSpFhGCil8T0pHtnEIiXGpmSK5QKimbMkj
	 tqLpgfh1n9EijV2UcC3f5J7jFtPtqW9Vn6K9s8HDNON/aPhGlYrCpoabpSlSpGB3rc
	 /cKTFPb0gwi3IplVZAVAcaayJfjltYQzlGhYEfkBWEYuJZUgmBLgoke4H3GZR1jLNg
	 ECnGshKMs0prg==
Received: from out1.mail.ruhr-uni-bochum.de (localhost [127.0.0.1])
	by mx1.mail.ruhr-uni-bochum.de (Postfix idis) with ESMTP id 4jnZr71lZjz8SP3;
	Sun, 13 Dec 2026 21:37:43 +0100 (CET)
X-Envelope-Sender: <Robert.Externbrink@ruhr-uni-bochum.de>
X-RUB-Notes: Internal origin=IPv6:2a05:3e00:c:100f:134:147:179:218
Received: from mail.exchange.ruhr-uni-bochum.de (ex24srv-2.ruhr-uni-bochum.de [IPv6:2a05:3e00:c:100f:134:147:179:218])
	by out1.mail.ruhr-uni-bochum.de (Postfix mi-int) with ESMTPS id 4jnZr52M2gz8SKN;
	Sun, 13 Dec 2026 21:37:40 +0100 (CET)
X-Virus-Status: Clean
X-Virus-Scanned: clamav-milter 1.5.2 at mx1.mail.ruhr-uni-bochum.de
Received: from ex24srv-2.ruhr-uni-bochum.de (134.147.179.218) by
 ex24srv-2.ruhr-uni-bochum.de (134.147.179.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 21:37:40 +0100
Received: from ex24srv-2.ruhr-uni-bochum.de ([fe80::9cff:78ed:d8d8:1426]) by
 ex24srv-2.ruhr-uni-bochum.de ([fe80::9cff:78ed:d8d8:1426%14]) with mapi id
 15.02.2562.058; Sun, 13 Dec 2026 21:37:40 +0100
From: "Externbrink, Robert" <Robert.Externbrink@ruhr-uni-bochum.de>
To: "dennis.dalessandro@cornelisnetworks.com"
	<dennis.dalessandro@cornelisnetworks.com>, "m.szyprowski@samsung.com"
	<m.szyprowski@samsung.com>, "robin.murphy@arm.com" <robin.murphy@arm.com>
CC: "jgg@ziepe.ca" <jgg@ziepe.ca>, "leon@kernel.org" <leon@kernel.org>,
	"david@kernel.org" <david@kernel.org>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: [REGRESSION] RDMA/hfi1: eager receive mmap fails on Omni-Path 100
Thread-Topic: [REGRESSION] RDMA/hfi1: eager receive mmap fails on Omni-Path
 100
Thread-Index: AQHdi0HMdAA4/L2VO0KWtb3SJ4FqtA==
Date: Sun, 13 Dec 2026 20:37:40 +0000
Message-ID: <da03982e-a091-4097-b431-f980e271d0e7@rub.de>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="utf-8"
Content-ID: <13CEAA1682733645ADA78E9607DFF3E8@ruhr-uni-bochum.de>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SGkgRGVubmlzLCBNYXJlaywgUm9iaW4gYW5kIGFsbCwNCg0KT24gdHdvIHg4Ni02NCBob3N0cyB3
aXRoIENvcm5lbGlzIE5ldHdvcmtzIE9tbmktUGF0aCAxMDAgYWRhcHRlcnMNCihzaW5nbGUgcG9y
dCwgUENJZSB4MTYpLCB3ZSBzZWUgbW1hcCgpIGZhaWwgd2l0aCBFSU5WQUwgZm9yIHRoZSBIRkkx
IA0KZWFnZXIgcmVjZWl2ZSBidWZmZXIuIFRoaXMgcHJldmVudHMgYm90aCBPUFggYW5kIFBTTTIg
ZnJvbSBpbml0aWFsaXppbmcuDQoNClRoZSBhZmZlY3RlZCBrZXJuZWwgaXMgRmVkb3JhIDcuMy44
LTMwMC5mYzQ1Lng4Nl82NCB3aXRoIGlvbW11PXB0Lg0KVGhlIHNhbWUgb3BlcmF0aW9uIHdvcmtl
ZCBvbiBvbmUgb2YgdGhlc2UgaG9zdHMgd2l0aCBhbiBFTDktYmFzZWQNCjUuMTQga2VybmVsLiBS
ZWJ1aWxkaW5nIHRoZSB1bm1vZGlmaWVkIDcuMy44IEhGSTEgZHJpdmVyIGRpZCBub3QNCmNoYW5n
ZSB0aGUgcmVzdWx0Lg0KDQpXZSBjYW4gcmVwcm9kdWNlIHRoaXMgYXMgYW4gdW5wcml2aWxlZ2Vk
IHVzZXIgd2l0aG91dCBNUEkgb3INCmxpYmZhYnJpYy4gQWZ0ZXIgYXNzaWduaW5nIGEgY29udGV4
dCBhbmQgcXVlcnlpbmcgSEZJMV9JT0NUTF9DVFhUX0lORk8NCmFuZCBIRkkxX0lPQ1RMX1VTRVJf
SU5GTywgd2UgbWFwIHRoZSByZWNlaXZlIGJ1ZmZlcnMgd2l0aCBQUk9UX1JFQUQNCmFuZCBNQVBf
U0hBUkVELiBUaGUgMjU2IEtpQiBoZWFkZXIgcXVldWUgbWFwcyBzdWNjZXNzZnVsbHkuIFRoZSA4
IE1pQg0KZWFnZXIgbWFwcGluZyBhdCByY3ZlZ3JfYnVmYmFzZSAoMzIgeCAyNTYgS2lCKSBmYWls
cyB3aXRoIEVJTlZBTCwNCndpdGggYW5kIHdpdGhvdXQgTUFQX0xPQ0tFRC4NCg0KSEZJMSB0ZW1w
b3JhcmlseSBuYXJyb3dzIHRoZSBzYW1lIFZNQSBmb3IgZWFjaCBETUEgYWxsb2NhdGlvbi4gV2l0
aA0KdGhlIFBGTiB0cmFja2luZyBpbnRyb2R1Y2VkIGJ5IGY4ZTk3NjEzZmVkMiwgdGhlIHNlY29u
ZCBmdWxsLVZNQQ0KcmVtYXAgZW5jb3VudGVycyB0aGUgZmlyc3QgbWFwcGluZydzIHRyYWNraW5n
IGNvbnRleHQuIEEgUUVNVSBQQ0kNCnRlc3QgcmVwcm9kdWNlcyB0aGUgZmFpbHVyZSBvbiB0aGUg
c2Vjb25kIGFsbG9jYXRpb24gd2l0aCBkaXJlY3QgRE1BDQphbmQgSU9NTVUgcGFzc3Rocm91Z2gu
IFRyYW5zbGF0ZWQgSU9NTVUgRE1BIHdvcmtlZCBpbiB0aGF0IHRlc3QuDQpXZSBpZGVudGlmaWVk
IHRoZSBjb21taXQgYnkgc291cmNlIGNvbXBhcmlzb24gYW5kIHJlcHJvZHVjdGlvbi4NCldlIGhh
dmUgbm90IGRvbmUgYSBoYXJkd2FyZSBiaXNlY3Rpb24uDQoNCldlIGhhdmUgYSB0d28tcGF0Y2gg
UkZDIHRoYXQga2VlcHMgdGhlIFZNQSBpbnRhY3QgYW5kIG1hcHMgZWFjaA0KY29tcGxldGUgY29o
ZXJlbnQgYWxsb2NhdGlvbiBhdCBpdHMgb3duIGFkZHJlc3MuIFdvdWxkIHlvdSBwcmVmZXIgYQ0K
Y29tbW9uIERNQSBoZWxwZXIgZm9yIHRoaXMgb3Igc2VwYXJhdGUgRE1BIGJhY2tlbmQgb3BlcmF0
aW9ucz8gV2hpY2gNCnRyZWUgd291bGQgYmUgdGhlIGJlc3QgZml0IGZvciB0aGUgc2VyaWVzPw0K
DQpUaGUgcHJvcG9zZWQgcGFpciB3YXMgdGVzdGVkIHdpdGggYSB2aXJ0dWFsIFBDSSBkZXZpY2Uu
IE9uIHRoZSByZWFsDQpPbW5pLVBhdGggMTAwIGFkYXB0ZXJzIHdlIHRlc3RlZCBzZXBhcmF0ZSBk
cml2ZXItb25seSBjaGFuZ2VzLg0KT3BlbkFJIENvZGV4IGFzc2lzdGVkIHdpdGggdGhlIGFuYWx5
c2lzLCBjb2RlLCB0ZXN0cyBhbmQgZHJhZnRpbmcuDQoNClRoYW5rcywNClJvYmVydCBFeHRlcm5i
cmluaw0K
