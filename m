Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150807;
	b=n50QL2+uSyYTD6nMP0EJwSjAzrjG9JRrceOYOJPm4V8YqP6iBLsBJ8HirUdhf6V6C+oV
	 +iiXDvctSNP7U+nxMrBwxiX9JT9Onynr6Em6iXF/W80WN6t94Nx8FuGof6bvCFaytIpfa
	 zBE89REXcE6Uy3RioVaMftAlbhynxAURIGSRkjLXSRuLXpPyqH/T/N/DtxLkFk1duRzRo
	 jAu5RGJLOEYt1AEapAJdmuSvcE2YzFXuMvTJ1CT8jrYh3yzWSHD/PKCqMtObRwOENXn0K
	 Ejkll3HZgHjWKLPMSIKTC++PLOQyW3PzJ+TDQuxE+FhoyHcMfQOox/udwcPGmjz/6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150807;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=w3jHW3AduveuQ6bNKnXInXx6iBpFeZd9yjLlimd57s0=;
	b=M19SWFwlj69ajZhtqiOeqSCXknIKnUQasZgluGY+mNJ+eFN9oNd1kVVBYUgh/yrrP/rl
	 7iQ697w5YQAzVKzrYDxJtHF8zmDE2IKj4dcHPnz/FEhzi/Qqf8HB1lIhyYO8kNBydl8Pw
	 h6XEjnPi9IjOCWi3QRUHQcTus+jAujLOPUIsL0iqOkgpDFAFNVBNmSDeOFTDPPoiuLxCL
	 77BGosuvdk15Lgljd+v07nMjA9P9Tz6qlqjMqDIB46jwmyl1zRJ+ist2mCsuYgV11ud7U
	 EpKLZ6vfmDssJM/EknWNrPqvkKG7PFv52ZqzQDITMmoiechTZtmzAKraQ/S4Zaw9+1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZthGvJEW;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB28660A262A;
	Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB28660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZthGvJEW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=w3jHW3AduveuQ6bNKnXInXx6iBpFeZd9yjLlimd57s0=; b=Z
	thGvJEWlzPYW0O+1D7XHXN5T+JXbujcSUqf/0EILjU8JEUaRcYpRl/M/kShRgoqu
	rcG65Dh/faIi4G2/Ms3oNdhx/oDFwloS/7RkOn8aXnhuOShFFbnvmCN2GnuHWiRi
	NHrJWVwbiW9a4dFp8oP/iOAJI7VzXhKAeqkCg9v2+8=
Date: Sun, 13 Dec 2026 16:32:44 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Mark Bloch" <mbloch@nvidia.com>
Cc: saeedm@nvidia.com, tariqt@nvidia.com, leon@kernel.org,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH net-next] net/mlx5e: TC, Fix CT label mapping leak in
 NIC flows
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <4f37dc2b-3389-490c-9974-dd9ce1f206b9@nvidia.com>
References: <20261213054248.926697-1-fuwh1120@163.com>
 <4f37dc2b-3389-490c-9974-dd9ce1f206b9@nvidia.com>
X-NTES-SC: AL_Qu2SBf2ev08t4iicZ+kfmUwSj+s8WsO0vf4i245fO5B+jBDo2i8PZHR6FkXmwdi3FRuquQicXjd82/Z9eZRbZKIRatpVoZWkQjAUmV/9MxaGsw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <4d765101.1551.1a26e886f36.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:iigvCgD3N+ctWB5ryqWBAA--.141W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7Q2DI2seWC2k1gAA3y
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLCBNYXJrCgpBdCAyMDI2LTEyLTEzIDE2OjE1OjUyLCAiTWFyayBCbG9jaCIgPG1ibG9jaEBu
dmlkaWEuY29tPiB3cm90ZToKPgo+bWx4NSBzdXBwb3J0cyBmbG93ZXIgaW4gTklDIG1vZGUsIHdo
ZXJlIGEgdXNlciBjYW4gY29uZmlndXJlIFRDIHJ1bGVzCj5vbiBOSUMgUlguIE9uIGEgY2hhbmdl
IGZyb20gbGVnYWN5IHRvIHN3aXRjaGRldiB0aGUgZHJpdmVyIGRlbGV0ZXMKPnRob3NlIHJ1bGVz
IHdoZW4gaXQgY2xlYW5zIHVwIHRoZSBOSUMgcHJvZmlsZS4KPgo+QXQgdGhhdCBwb2ludCB0aGUg
ZXN3aXRjaCBtb2RlIGlzIGFscmVhZHkgc3dpdGNoZGV2LCBzbwo+Z2V0X2N0X3ByaXYocHJpdikg
cmV0dXJucyB0aGUgdXBsaW5rJ3MgY3RfcHJpdiwgd2hpY2ggaXMgbm90IHNldCB1cAo+eWV0LiBU
aGUgcmVmZXJlbmNlIGlzIG5vdCByZWxlYXNlZCBhbmQgc3RpbGwgbGVha3MuCj4KPlRoaXMgc2hv
dWxkIHByb2JhYmx5IGJlOgo+bWx4NV90Y19jdF9tYXRjaF9kZWwodGMtPmN0LCAmYXR0ci0+Y3Rf
YXR0cik7Cj4KPj4gIAltbHg1X3RjX2N0X2RlbGV0ZV9mbG93KGdldF9jdF9wcml2KGZsb3ctPnBy
aXYpLCBhdHRyKTsKPgo+VGhlIHNhbWUgbG9va3VwIGxvb2tzIHdvcnNlIG9uIHRoaXMgbGluZS4g
T24gYQo+Y2hhbmdlIHRvIHN3aXRjaGRldiBnZXRfY3RfcHJpdigpIHJldHVybnMgTlVMTCBoZXJl
LCBhbmQKPmZvciBhIE5JQyBmbG93IHdpdGggYSBjdCBhY3Rpb24gbWx4NV90Y19jdF9kZWxldGVf
ZmxvdygpIHRoZW4gdGFrZXMKPnByaXYtPmNvbnRyb2xfbG9jayBvbiBhIE5VTEwgY3RfcHJpdi4K
Pgo+VXNpbmcgdGMtPmN0IGhlcmUgYXMgd2VsbCB3b3VsZCBjb3ZlciBpdC4gU2hvdWxkIGJlIGEg
c2VwYXJhdGUgcGF0Y2gKPmlmIHlvdSBkb24ndCBtaW5kIGZpeGluZyB0aGlzIGFzIHdlbGwuCj4K
Pk1hcmsKPgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3LiBJIHdpbGwgc2VuZCBhIHYyIHNlcmllcyB3
aXRoIGEgc2VwYXJhdGUgcGF0Y2ggdG8gZml4CnRoZSBleGlzdGluZyBtbHg1X3RjX2N0X2RlbGV0
ZV9mbG93KCkgY2FsbCBhcyB3ZWxsLgoKQmVzdCBSZWdhcmRzLApXYW5odWk=
