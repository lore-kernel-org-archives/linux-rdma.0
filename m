Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526601;
	b=ddDi1Nce19eD5nf+qP3tcYCzFVO/UQxp5fJViMIh3llSC4tqPXOlTtVM1JCwEhrncv3s
	 ttDsa7udwcZXc8GqalIlEzJ9pn4Aa7IEjLALTeuSImzKOVUsgw0/Cr4U+gqeA6zHYM+1H
	 9qO3MlwvydLuFAin9iSfOPPGmGdE1okWTuV5MhsenRnyHB3A81QgJe2XeWzt/+WJfFYis
	 llYEIXGUaEOl9DuF2Oic0T/Te+M3Rf8bEA/hCcHNyDbcO2yUp3FxFs8/iI4/o7FonleOi
	 JGEc4TlMwr7gZBBhFbKtNrLt+/E9H3tyUR42UiFfOCi3caMnL/ZaqF6ZEnckgbtJ5qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=yF2mEqziKt73qNFJnf+8QVj+J1zQpHhHnhiC1E9JcSw=;
	b=ead0tl5HByZ0Q/X8uiSkHhBROgW+1xNFmELz2cKa5FKndLG9rWh4DVqhJ2hJOFoZ0f0h
	 e9rUVuZbc7vWVlC5x2+yKHmNScFwJxt2+ZPFyLziUDTz53Y8PObOhYnvV8pa1qwcjbDMM
	 rD4dCeSxyzYDQ4qVVGS64uMV6XC+Ofwi+qX/IhKTvALUzPXMq/kRHU7v8cGRZ4raMAnz3
	 td14cIZEPrNemn+nyhPO70TkGgFLA0PmKuGMi+vxkWA1ftZ00EP2DC5oU1IpDbQB8JlNr
	 xw47x7j2+wMMYPl+oWydf+ORb+y44xksddAZ+XENGovN1Z9nZSk7D2fOnAFUGVV/mRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CztBbdBh;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F96D606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 03:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F96D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CztBbdBh
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921db6a9009so36284026d6.3
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 19:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796526600; x=1797131400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yF2mEqziKt73qNFJnf+8QVj+J1zQpHhHnhiC1E9JcSw=;
        b=CztBbdBhQJJJwDrSMPf2pNNwYbkXqLhoTI1EURQzv1iaP+lrDUhuFRKariC5x5vpEz
         GDsxdg68YEdNl4lRl1KuYSvGRq1DiF6/eZ0rDbkJOiRdGWmJ/1o6tp2XyV8gAyejHj0n
         imTBsv7qOFBPImOyEC1xDLHBztS1KXkSmmZ0dOgSx9z7MfQx9XtuHOnArRW1QrBQWOYN
         /kcetmmbjJnKj6al9Rg08l4BxNNm9y18xj8R9y36zaCgdnkaXF92cg/39QoodETrVAPx
         cfvxaB62PsDy/X8pInPTgVf7PtWR5yuTB1/J+yd7/LH3s9OZnErgS1ALQFjekBjKN4p7
         J6Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526600; x=1797131400;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yF2mEqziKt73qNFJnf+8QVj+J1zQpHhHnhiC1E9JcSw=;
        b=ITuoefxyiCb5Gor3sIxwamnYhGZMM+Zns6yZrWkAa0Q8EAk6tHYNRsD3J1PUkXTmTh
         BsKL662Mp+2fDYWzaKFJQOBBZHXvC03fWNOks5b8llywTRLN1ZeFo2CSM61E+tIjD9Cf
         9DJj79xm24DuzDTrjqBRrFJKV2rTmycODwVFlyKGKyqoo8pHZLpQiSQLvnstb8tbzuzw
         szgMfd5u6P6TZFVisyNsUYNiF1raDnzvkyMAJwFeQ1ZHC6v4/lAg0RvBxGSDn+JuhmOr
         uRG1OBvx7t+GPX7vm2diWtTKunnpgHYpyaw3NIIl+SCK6Pvig5MSnQP9cIDap8nH7SaR
         JkYQ==
X-Forwarded-Encrypted: i=1; AL+hErHExEhhuD6Ewj6OEu8kE0hiMIcy2uJOtAdleLacO+u5Ay6JD+eddJUvb5GRoDdcqwA65dXPwEp7Debg@vger.kernel.org
X-Gm-Message-State: APuU4Z/5u29lCQRbwMThKo2X0xBvwl68X02lgEx5FBiDUsEUDCcj0kTx
	4MQESd4nI4J6qgnEZLr9S6gXj5OQpegz1cWK9gOhiKNPrfaGLzt2/OfUYMRkXtar94Jsc0Y3ZsO
	D4U9vaJ3Kgw==
X-Received: from qtzz16-n2.prod.google.com ([2002:a05:622a:ab10:20b0:53b:fb6b:5bc0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8884:b0:535:1d90:ebcd
 with SMTP id d75a77b69052e-55e38974749mr105361651cf.27.1796526599948; Sat, 05
 Dec 2026 19:09:59 -0800 (PST)
Date: Sat, 05 Dec 2026 22:09:59 -0500
In-Reply-To: <willemb.2289dc378a528@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130031453.15554-1-mdshahid03@gmail.com> <179609503866.3146.730672463716113079@kernel.org>
 <willemb.2289dc378a528@google.com>
Message-ID: <willemb.11a26608d0051@google.com>
Subject: Re: [PATCH net] net/mlx4: fix missing error code in SR-IOV validation
From: willemb@google.com
To: willemb@google.com, netdev-bot+sashiko@kernel.org, mdshahid03@gmail.com
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, matanb@mellanox.com, 
	ogerlitz@mellanox.com, jackm@dev.mellanox.co.il, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

d2lsbGVtYkAgd3JvdGU6DQo+IG5ldGRldi1ib3Qrc2FzaGlrb0Agd3JvdGU6DQo+ID4gVGhhbmsg
eW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMiBwb3Rl
bnRpYWwNCj4gPiBpc3N1ZShzKSB0byBjb25zaWRlci4NCg0KPiA+IENyaXRpY2FsOiAwIMK3IEhp
Z2g6IDEgwrcgTWVkaXVtOiAwIMK3IExvdzogMQ0KDQo+ID4gSWYgeW91IGJlbGlldmUgbm9uZSBv
ZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRlLCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiA+IGlz
c3VlIG9mIE1lZGl1bSBzZXZlcml0eSBvciBoaWdoZXIgYW5kIGV4cGxhaW4gd2h5IHRoZSBBSSBp
cyB3cm9uZy4NCj4gPiBJZiBhbnkgb2YgdGhlbSBhcmUgbGVnaXRpbWF0ZSBhbmQgeW91IHBsYW4g
dG8gcmVzcGluLCBwbGVhc2UgbGV0ICANCj4gcGF0Y2h3b3JrDQo+ID4ga25vdyBieSBpbmNsdWRp
bmcgInB3LWJvdDogY3IiIGFzIGEgc2VwYXJhdGUgbGluZSBhdCB0aGUgZW5kIG9mIHlvdXIgIA0K
PiByZXBseQ0KPiA+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVub3VnaCkuDQoNCj4g
PiAtIFtIaWdoXSBUaGUgZml4IGlzIGluY29tcGxldGUuDQo+ID4gLSBbTG93XSBUaGUgY29tbWl0
IG1lc3NhZ2UgdW5kZXJzdGF0ZXMgdGhlIGltcGFjdCBhbmQgbGVhdmVzIG91dCB3aGVuICANCj4g
dGhlDQo+ID4gICAgYnVnIHRyaWdnZXJzLg0KDQo+ID4gLS0NCg0KPiA+IG5ldC9tbHg0OiBmaXgg
bWlzc2luZyBlcnJvciBjb2RlIGluIFNSLUlPViB2YWxpZGF0aW9uDQoNCj4gPiBUaGUgcGF0Y2gg
c2V0cyBlcnIgdG8gLUVJTlZBTCB3aGVuIFNSSU9WX1ZBTElEX1NUQVRFKCkgZmFpbHMgaW4gdGhl
DQo+ID4gbm9uLVNZU19FUVMgYnJhbmNoIG9mIG1seDRfbG9hZF9vbmUoKS4gQmVmb3JlIHRoaXMs
IHRoZSBmdW5jdGlvbiBqdW1wZWQNCj4gPiB0byBlcnJfc3Jpb3Ygd2l0aCBlcnIgc3RpbGwgMCBh
bmQgcmVwb3J0ZWQgc3VjY2Vzcy4NCg0KPiA+ID4gT3RoZXJ3aXNlLCBtbHg0X2xvYWRfb25lKCkg
bWF5IHJldHVybiBzdWNjZXNzIGV2ZW4gdGhvdWdoDQo+ID4gPiBTUi1JT1YgaW5pdGlhbGl6YXRp
b24gZmFpbGVkLg0KDQo+ID4gW1NldmVyaXR5OiBMb3ddDQo+ID4gVGhpcyBpc24ndCBhIGJ1Zywg
YnV0IGNvdWxkIHRoZSBjb21taXQgbWVzc2FnZSBkZXNjcmliZSB0aGUgaW1wYWN0IG1vcmUNCj4g
PiBwcmVjaXNlbHk/DQoNCj4gPiBXaGVuIG1seDRfbG9hZF9vbmUoKSByZXR1cm5zIDAgaGVyZSwg
dGhlIGVycl9zcmlvdi0+ZXJyX2FkZXYgdW53aW5kIGhhcw0KPiA+IGFscmVhZHkgZG9uZSBhbGwg
b2YgdGhpczoNCg0KPiA+ICAgIC0gZGlzYWJsZWQgU1ItSU9WDQo+ID4gICAgLSBkZWNyZW1lbnRl
ZCBwZl9sb2FkaW5nDQo+ID4gICAgLSBmcmVlZCBkZXZfdmZzDQo+ID4gICAgLSByZWxlYXNlZCBI
Q0Egb3duZXJzaGlwDQo+ID4gICAgLSBmcmVlZCBkZXZfY2FwDQo+ID4gICAgLSBjbGVhbmVkIHVw
IHRoZSBhZGV2IHN0YXRlDQoNCj4gPiBQcm9iZSBvciBhIHJlbG9hZCB0aGVuIHJlcG9ydHMgc3Vj
Y2VzcyBmb3IgYSBkZXZpY2UgdGhhdCBoYXMgYWxyZWFkeQ0KPiA+IGJlZW4gdG9ybiBkb3duLg0K
DQo+ID4gSXQgY291bGQgYWxzbyBzYXkgd2hlbiBTUklPVl9WQUxJRF9TVEFURSgpIGNhbiBmYWls
LiBBcyBmYXIgYXMgSSBjYW4NCj4gPiB0ZWxsLCB0aGUgb25seSB3YXkgaXMgdGhyb3VnaCB0aGUg
ZmFpbHVyZSBleGl0cyBvZiBtbHg0X2VuYWJsZV9zcmlvdigpLA0KPiA+IHdoZW4gZGV2LT5mbGFn
cyBhbHJlYWR5IGhhcyBNTFg0X0ZMQUdfU1JJT1Ygc2V0IChleGlzdGluZ192ZnMgIT0gMCk6DQoN
Cj4gPiBkcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg0L21haW4uYzptbHg0X2VuYWJs
ZV9zcmlvdigpIHsNCj4gPiAgICAgIC4uLg0KPiA+IGRpc2FibGVfc3Jpb3Y6DQo+ID4gCWF0b21p
Y19kZWMoJnBmX2xvYWRpbmcpOw0KPiA+IGZyZWVfbWVtOg0KPiA+IAlkZXYtPnBlcnNpc3QtPm51
bV92ZnMgPSAwOw0KPiA+IAlrZnJlZShkZXYtPmRldl92ZnMpOw0KPiA+IAlkZXYtPmRldl92ZnMg
PSBOVUxMOw0KPiA+IAlyZXR1cm4gZGV2X2ZsYWdzICYgfk1MWDRfRkxBR19NQVNURVI7DQo+ID4g
fQ0KDQo+ID4gSWYgdGhlIGRldl92ZnMgYWxsb2NhdGlvbiBmYWlscywgZm9yIGV4YW1wbGUsIHRo
aXMgbGVhdmVzICANCj4gTUxYNF9GTEFHX1NSSU9WDQo+ID4gc2V0IHdpdGhvdXQgTUxYNF9GTEFH
X01BU1RFUi4NCg0KPiA+IFRoZSBGaXhlczogdGFyZ2V0IDdhZTBlNDAwY2Q5MyBnb2VzIGJhY2sg
dG8gMjAxNC4gU2hvdWxkIHRoaXMgYWxzbyBjYXJyeQ0KPiA+IENjOiBzdGFibGVAdmdlci5rZXJu
ZWwub3JnPyBEb2N1bWVudGF0aW9uL3Byb2Nlc3MvbWFpbnRhaW5lci1uZXRkZXYucnN0DQo+ID4g
bm93IGFza3MgbmV0ZGV2IHBhdGNoZXMgdG8gZm9sbG93IHRoZSBzdGFuZGFyZCBzdGFibGUgcnVs
ZXMuDQoNCj4gPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9t
bHg0L21haW4uYw0KPiA+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NC9tYWlu
LmMNCj4gPiA+IGluZGV4IDAzNjEzNWRmMjNiZjEuLmMzNjYxYTM0NmMxOWUgMTAwNjQ0DQo+ID4g
PiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9tZWxsYW5veC9tbHg0L21haW4uYw0KPiA+ID4g
KysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NC9tYWluLmMNCj4gPiA+IEBA
IC0zNTE5LDYgKzM1MTksNyBAQCBzdGF0aWMgaW50IG1seDRfbG9hZF9vbmUoc3RydWN0IHBjaV9k
ZXYgKnBkZXYsDQo+ID4gaW50IHBjaV9kZXZfZGF0YSwNCj4gPiA+ICAJCQkJZGV2LT5mbGFncyA9
IGRldl9mbGFnczsNCj4gPiA+ICAJCQkJaWYgKCFTUklPVl9WQUxJRF9TVEFURShkZXYtPmZsYWdz
KSkgew0KPiA+ID4gIAkJCQkJbWx4NF9lcnIoZGV2LCAiSW52YWxpZCBTUklPViBzdGF0ZVxuIik7
DQo+ID4gPiArCQkJCQllcnIgPSAtRUlOVkFMOw0KPiA+ID4gIAkJCQkJZ290byBlcnJfc3Jpb3Y7
DQo+ID4gPiAgCQkJCX0NCj4gPiA+ICAJCQkJZXJyID0gbWx4NF9yZXNldChkZXYpOw0KDQo+ID4g
W1NldmVyaXR5OiBIaWdoXQ0KPiA+IEFyZSB0aGVyZSB0d28gbW9yZSBTUi1JT1YgdmFsaWRhdGlv
biBzaXRlcyBpbiBtbHg0X2xvYWRfb25lKCkgd2l0aCB0aGUNCj4gPiBzYW1lIHByb2JsZW0/IEJv
dGgganVtcCB0byBlcnJfZncgd2hpbGUgZXJyIGlzIHN0aWxsIDAgZnJvbSB0aGUNCj4gPiBzdWNj
ZXNzZnVsIG1seDRfUVVFUllfREVWX0NBUCgpIGp1c3QgYmVmb3JlOg0KDQo+ID4gZHJpdmVycy9u
ZXQvZXRoZXJuZXQvbWVsbGFub3gvbWx4NC9tYWluLmM6bWx4NF9sb2FkX29uZSgpIHsNCj4gPiAg
ICAgIC4uLg0KPiA+IAkJCWVyciA9IG1seDRfUVVFUllfREVWX0NBUChkZXYsIGRldl9jYXApOw0K
PiA+IAkJCWlmIChlcnIpIHsNCj4gPiAJCQkJbWx4NF9lcnIoZGV2LCAiUVVFUllfREVWX0NBUCBj
b21tYW5kIGZhaWxlZCwgYWJvcnRpbmcuXG4iKTsNCj4gPiAJCQkJZ290byBlcnJfZnc7DQo+ID4g
CQkJfQ0KDQo+ID4gCQkJaWYgKG1seDRfY2hlY2tfZGV2X2NhcChkZXYsIGRldl9jYXAsIG52ZnMp
KQ0KPiA+IAkJCQlnb3RvIGVycl9mdzsNCj4gPiAgICAgIC4uLg0KPiA+IH0NCg0KPiBJZiB0aGVy
ZSBhcmUgbW9yZSBzdWNoIGNhc2VzLCBwbGVhc2UgZml4IHRoZW0gYWxsIGluIG9uZSBnby4NCg0K
QWN0dWFsbHkNCg0KUGxlYXNlIGNvbWJpbmUgdGhpcyBwYXRjaCB3aXRoIHlvdXIgc2VwYXJhdGUg
bWx4NF9sb2FkX29uZSgpIHBhdGNoIChib3RoICANCnJlc29sdmUgdGhlIHNpYmxpbmcgc2l0ZXMg
ZmxhZ2dlZCBieSBTYXNoaWtvIG9uIGVhY2ggb3RoZXIpIGFuZCBpbmNsdWRlIHRoZSAgDQpkaXNj
b3ZlcnkgYW5kIHRlc3RpbmcgaW5mb3JtYXRpb24gcmVxdWVzdGVkIGJ5IG5ldGRldi1ib3Qrc2lu
Zm8uIElmIHRoZXNlICANCmxlZ2FjeSBTUi1JT1YgZXJyb3IgcGF0aHMgYXJlIHVudGVzdGVkLCBw
bGVhc2UgdGFyZ2V0IFtQQVRDSCBuZXQtbmV4dF0gKG5vdyAgDQpvcGVuKSB3aXRoIENjOiBzdGFi
bGUrbm9hdXRvc2VsQGtlcm5lbC5vcmcgIyB1bnRlc3RlZCBmaXggdG8gdW5saWtlbHkgIA0KZHJp
dmVyIGVycm9yIHBhdGggd2hpbGUga2VlcGluZyB0aGUgRml4ZXMgYW5kIFJldmlld2VkLWJ5IHRh
Z3MuDQoNCj4gcHctYm90OiBjcg0KDQoNCg==
