Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104539;
	b=gJB+tL+NtHAU9pw+vCq1eIAbbw6olcwBk4oia/LhM0yVLHO/7NcG0m+L+xbjnbhb9OV7
	 d5g1nHx0ToKloMtnHDhf4VxqR1g5Xf43PxS/bXBvLv+bqVpgY6sQGQOKnyiJ+aA4wh2Yj
	 1vHB2/TNOZTeSmlfQudTys30V9ggEcm/mNhiEWYq8rM6v217AQBcQHt1Oy1uvHG8f65xB
	 Ejw+D1WGlmAhzvl2HsAlgn88Low0uaJSzNx2wryTW3HKQEAMDVFpBVUxn0zwKuopQVTGw
	 R9CKETr8K3FUHliSuHSuYKXbTg6kPbErKgk6hRNVRMf8o88KmNlFJ+iNDg4NfXar6Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104539;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TVMxsKGc9RTwh8lss5Y8K6cjQXq/opMHv661svw23cs=;
	b=vAWD/oHPOqaHI20vETrcOi0jVOktnSIgQMW511g99gwv4aNTBRLvvYPl9L2E8qpUwDp2
	 oyuB7Gj6XH8b4yCFy1P7YJ5UFF+QNobt1SzdG6lura6Vx4QmR489QoHfCn9DR2UMD/cac
	 8Wq2C/RqV36RPT1kLgjn8YpL9jaXZxkjsL1nJV79K9+e+n7g2QbQ+/YazY/kvFoQAvbeq
	 x+97THplRYJd1qnFQKScJ3EFSs7UU+W5eveViaCEjy8rRfDcI8t3jm9h9DieDF1yoELfH
	 NNLRx7n7CrIIqxtPrutUsbNIX9X1VDzRXesxQuj3S8YI87ub7z93tvM5JakxMSLIRRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BlHTwbp3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.48
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010048.outbound.protection.outlook.com [52.101.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66733606A31A;
	Thu, 24 Dec 2026 09:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BlHTwbp3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EJqvIsmjDJHMVxKgWq1ifbl6xVywgFD89jK2oOfxuapn7kqcU/DnW3kDlMRjT/KuqST0BK1M2ojmbkJUbfMYXpSfqU6UC11drnO96i9uwYLuQHh3nwcszLh+5Looz2urgt/BNcVyEElhH/dyePW5CgBpX/1kz3t+Iuk+v8hduHxJK0JuMBtQVD9kJZRJrGVuDtzgZ6qDEgfFT6N8AXp1P36dZczagLKEDY8fgA4s403pmEelFMov/SF5mRdKd8AKmQORRwbjBuLCc7U+ebqFF+VbhDAGOIrvIRxlRQ/l+R6SlQnWrCC5hZS/2nMbPL51xW5XDG6V57BDcIRoSHXVvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TVMxsKGc9RTwh8lss5Y8K6cjQXq/opMHv661svw23cs=;
 b=L9JkXX4L0mphl4TZSu6jWC5LTubiUuNKHdbcH9O/1Zoj0SvLFMUZVKAJdo01CQeh+zkDI/Y762mXBVeMd1Z8iGchWrOIbx6yEgToSdMxNe07coXg2WCoIzVwOYrfbpSca6O59ocE0PyEHldhQRF96CkNDcVOy5on244iTvA8OsCc+7/pG4TroUuaDZG/YlSY1suXEE0ZeBWN/ksyAeR9OGiVL2nXchGruSxfbrsO/2XRNmt/2hquVGCVDBhqh1QG+K41o90nBwLhZswhX4US9pU8jzxtyKS27X/k7x/7MIK/Pufwvri3Bq7OElpgKsVOrurCYSFtIge6GACHgBM5Sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TVMxsKGc9RTwh8lss5Y8K6cjQXq/opMHv661svw23cs=;
 b=BlHTwbp3ALItyb5MOg5SzV5fwngd1kn9AwXaGK2OdSxfqrCrC4Oa4BFoQS+yziXlHOUc87CW0oIWoDu2PAJnwpKOhFO2txwYVBPSXi1rVl8Q41HC75n1jTqhuqzN8DFq9o2nfDeFKy2+FfIH8IkfKPPIE+AsrtL3ckLNd4qkPNk=
Received: from DS4PR12MB464383.namprd12.prod.outlook.com (2603:10b6:8:506::11)
 by CH3PR12MB449639.namprd12.prod.outlook.com (2603:10b6:610:347::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:28:54 +0000
Received: from DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57]) by DS4PR12MB464383.namprd12.prod.outlook.com
 ([fe80::a014:862e:20e1:de57%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:28:54 +0000
From: "Agarwal, Nikhil" <nikhil.agarwal@amd.com>
To: Zhiyue Qiu <zhiyueqiu@microsoft.com>, "Gupta, Nipun"
	<Nipun.Gupta@amd.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Manish Awasthi
	<mawasthi@linux.microsoft.com>, "linux-rdma@vger.kernel.org"
	<linux-rdma@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Topic: [PATCH] cdx: Provide DMA parameters for CDX devices
Thread-Index: AQHdiO408wNt066cBkCUWkLqPjWwHbdsADBg
Date: Thu, 24 Dec 2026 09:28:54 +0000
Message-ID:
 <DS4PR12MB4643837E2A57CEC20FB32C001D9D26A@DS4PR12MB464383.namprd12.prod.outlook.com>
References:
 <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
In-Reply-To:
 <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ActionId=4ce7ba62-2f87-4485-9aad-0a56bb2f0fa6;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_ContentBits=0;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Enabled=true;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Method=Privileged;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Name=Non-Business
 v26;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SetDate=2026-12-24T09:27:55Z;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_f39aa4b3-b62d-42bf-8097-75e2c573ddfa_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR12MB464383:EE_|CH3PR12MB449639:EE_
x-ms-office365-filtering-correlation-id: 35f0c530-1648-4fed-1f76-08df61a0543a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|366016|1800799024|376014|23010399003|18002099003|38070700021|22082099003|10067099003|261102123227099003|261021121427099003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info:
 T//gduLhZtc+900f2eCBUH/I7L5Nx2N33gAFF4Y7crCeDVSIzoAKYcGvR58F02Obbg25hv+0NLnUquCzcBclCWb4blPBGnVd0jyanT+/MXRu9zDqcbP5gDyeuhS2PwF6+IoMjJ+j6km+XEKNvqmwYUJKfynrfIuJfKTQFtHJyxUs0zTPN/8T3ANe6P7PjbE+/eCk9iDCK8wdC6bqSUU1m02OEDlXwxnQeU9SjqF5CisHZm5nZRt0qBJ0YM2RGEgM7iyKmx0qyu5hOzVG9paRjiA5ie7m2d3dMb3kPLhpUIe8UF+dUs3SJK+6HN2x4O7Zn31bnHHo3M+tJrFcX6To9Y/bc+6SJxt/BRorwMPDLNOojrXOYw+xrkRjZ5j138OKrt5QWDE3kfW1gYukwQi6L+yHW/9hAWwQWks8YAaSC51dKYyEmgDMbHsjc07PrZdGNpnr98Yyxs4AVuZ82yKcbZM/nJerEj/xdjedamTU6EXzq/giPTKeVx53iB2ILXdQ2zUzB/DGP+VIkKT+yf2nk5gcztgBMDhjOvFasTPSgOrgsEUuzffSFIfLo1kQS19dTHGUtxl4LMCXJkLK3Z7muFmnFRxu5XsPVRbdpRjOOrE3zIccYrm4UQrLPw/3mUnGiGnYiOx831l7nSK18pKTJcwx7TQfKTZEGZ8bdYYKkJBKNbpuNEF+eR0MkzwvtLFqs9arPxoWD7pmUXr8xsqA3cL2BGRgdv/eGRPXfotRh2o=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB464383.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(1800799024)(376014)(23010399003)(18002099003)(38070700021)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nTEFyehj69AT2KyN5oK+FWV/HnybwSYdW6u/RlOjNGRuWjp7FbPclQNGC7FB?=
 =?us-ascii?Q?PLE5iKUikP/wDy6XJNUkLDo6tE2ZJcdIIhJ1Cb8N/fw0l7jGfW9lTDrvM3kU?=
 =?us-ascii?Q?m8EcC2fjbwpqpEBZbD3Pk+YIfFgi5VedL5Csr9voTZw6if9EMfdkV91tMPPF?=
 =?us-ascii?Q?taAJkvnIfdSkLDOpmKxT2r94kqlitnSvJvfKtdMDwITS7DuUC+OqlNYmOEvT?=
 =?us-ascii?Q?mHdYaXOfnS3jzZL0IDDI7tUyRlaTGQ+QwS01a9sbHxmqxqf5K9jmmz8aFJAH?=
 =?us-ascii?Q?G/tTzBlvsAu+S1vHjnD9UrUTj3J1Qprq9MX8aNIaU/6AAs16YyZUKaEKj6ew?=
 =?us-ascii?Q?nM7toYNhrsTUxIZNeKHQ3S4N2LaScr+XtVyYEk309l0WnTmsI1gJrRx6HKjK?=
 =?us-ascii?Q?yCoowRiOCvDSvHgtV8kCzFItGfRzT6fsurnobmV9i9vFXEKqQsH0BQsm8bic?=
 =?us-ascii?Q?DOPHZlH40KvXPXNze0a/nPnzjfpTfAW8/bovE2LP9fHi7mfJn0R7hQbntSjt?=
 =?us-ascii?Q?16tA0/NSy0gRM6GE8eagksG3cSHR8Q8VC6nxYeXO6jjYq9bz6FgKl059xUQy?=
 =?us-ascii?Q?VyS8Ryvk4doJO88/NelA3DhRPTgB9C9OgnNTf4XEsfdsLWstqvvxgjP00HXX?=
 =?us-ascii?Q?tom1OTeAweZe389EnHrozhVtzDVq6lpsCq2j/qBXClYSVSg12gZufWekokA6?=
 =?us-ascii?Q?QPTmw4jaggUCtTpozUvtSwSk+AW6hv/wOTPSHDIfQ4Wlx8MVlpbx7si/I1Gz?=
 =?us-ascii?Q?10XK3U67HinGjXVhSQw05Z6Gg27LYvNBWeFcNo+xcwcU90zY3rY9vzEELuFe?=
 =?us-ascii?Q?2r8AB+vIUZthsdLRlKys4IsLpppxZLWM3OGDRo3yuxqvm/qDrm65F2Ol2Vuq?=
 =?us-ascii?Q?ucBhjq0S5mGr1dO53rjYU4od71uyj9kGIAV9cPLMKDHOB/5MqFs8rBLldsaP?=
 =?us-ascii?Q?8o1IxTPVpXYJHl0X+SFCo3WjjdPT95bIEQ9163IIIWSl9tVZIYVM62DTiJ+w?=
 =?us-ascii?Q?4mTWhFJ+doPR9ISCTVolnrf6rIPOTazuOD8jnJ9H1HpNRH1fNZaGK2pM3RPF?=
 =?us-ascii?Q?NaRqzuBs1EaMId7Oa1DXpES8Zu17sy+il/7kjFwLaJKFJZBp8TxEru1eLAf7?=
 =?us-ascii?Q?EV7DscfcTuF7RXEuffP2y2gQHyWZ0b7HsojlA4PSxeNKy4kQvvKdGxNnzcKg?=
 =?us-ascii?Q?WMILRZhe0XjCsJvECDdm7+4JYEcNjgZ10yabLXlbNrQYeJ8iw/rypzkBF41B?=
 =?us-ascii?Q?8zSrJWp0LJ3wdqcO+sK+WcvlolMTA8nXGGOdSrZ26wHVPccwHC+dWGv5A7b7?=
 =?us-ascii?Q?KerivW2yRA4pNB6TxMDninODGjRx4fqg0CndsGZ3iHGCNdHsRjCiKYyVYdCK?=
 =?us-ascii?Q?TIwgfaFeYMiAkWos6OWY75foVq9tbTKGO0UG2BchcVN607X1bKhJNX4K37VF?=
 =?us-ascii?Q?L1rKcfqsb1DAaucycKJ2pjLQOTktCASnY0SxF79eNn+oj9spgUUTD9V5cI6y?=
 =?us-ascii?Q?nXnRr12Ob/mLyeBuK3aDGVV9UfxCUFUCXHwTxyezolMb8DYfHSebrYo6Sv3N?=
 =?us-ascii?Q?qRVME/FdzF3Ogs2lTW/PbWm2xdxR5bcKfMP135VhHsXJfpww/g2zBzSmk4qx?=
 =?us-ascii?Q?IF2Vtj4Ac++faGgr2LBkEBze00ULHQ8S+8Bp2zSI0gi+vYulg0ESy2N9Zdw9?=
 =?us-ascii?Q?hx/YRZKNeGofgfaCmvuN7jhVQsmqaNZV4TXIvMMZ6BBxtrVq?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB464383.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35f0c530-1648-4fed-1f76-08df61a0543a
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 09:28:54.5645
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TcAw4ooyybdDu7NuYUyq27334sfXAAgAqcZrpRekcZIl8q1lxlUMzRtOQCEs5sWK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB449639



> -----Original Message-----
> From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
> Sent: Friday, December 11, 2026 3:19 AM
> To: Gupta, Nipun <Nipun.Gupta@amd.com>; Agarwal, Nikhil
> <nikhil.agarwal@amd.com>; Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Konstantin Taranov <kotaranov@microsoft.com>; Manish Awasthi
> <mawasthi@linux.microsoft.com>; linux-rdma@vger.kernel.org; linux-
> kernel@vger.kernel.org
> Subject: [PATCH] cdx: Provide DMA parameters for CDX devices
>=20
> cdx_device_add() leaves dev->dma_parms unset. This prevents CDX drivers f=
rom
> setting DMA segment limits and causes ib_register_device() to warn when a=
 CDX
> endpoint is passed as the DMA device.
>=20
> Embed the DMA parameters in struct cdx_device and initialize the pointer =
before
> device_add(). This lets the MANA CDX driver set the maximum segment size =
used
> for RDMA memory registration.
>=20
> Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
Acked-by: Nikhil Agarwal <nikhil.agarwal@amd.com>
