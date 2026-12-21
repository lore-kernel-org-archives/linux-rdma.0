Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836716;
	b=3fD2dLHFayvBzCAGtdyNNtaPRpeVFS6ri2lk8Z4v/sbxd3GBrFQPsk2QxbvHZgm+bUB0
	 fEmSeJZebux6to+bJ14JyZbNVE6h5lltlZ0uutxs/Og7iCk14PJMlSSSYeVlGnqbAsMMC
	 hwa/PuwcZzhAA3s3M7NVlj44KDwvSwsCxcLdyRtI5hrouAUDu0LjYOJDEZFSFYQ2tMrdE
	 /G856a1mYBTbQV+Rh9l6nT1v8tLy7/4dP4IU+qIX40QeHwZ35TWVdGJHudH3FBor8eWkr
	 UOZYRrK0HwkGK1fj6Jwu8b60EqmBpSvKXgxxAxFrDV5qXXQHJzc/gXyJLNOYV7/qOKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836716;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PLBAhDtlPiXDeo0AituM74EqqbtdHp5juqYW3iDu1ko=;
	b=YjWcz8boG+wW+zdaVVAgkW97pr2srvWRP1NZSTktLeV3d6DtSvxGp9LHizLg0cG5aa90
	 wdDXhOG6jPae6BVadVwCzb8k5AVql0Ct/xu2YeE1w9wuwR5G8DuaWCx/fcEs66blruH0Q
	 RfIgACt1/0PHWHoGZuGKE/59I1VBoEl5l8mDKwf4/2GEeKHXIxJk49SQXsBwq7nk6ZE4U
	 1fwEwc873e0Ihn3BJjCe6/zIsaFk6nO8TJSPk998KqVKzjsEeNg2GyW2GTWx+S4+cIP2R
	 6Dhor8142fNHIb0aO5VbOeBarPjEvkiQAxev6HPdKgOe6GY6z46uqL+E5NMS3xS1IsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ua+XvAeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.55
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010055.outbound.protection.outlook.com [52.101.85.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74865606A333;
	Mon, 21 Dec 2026 07:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74865606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ua+XvAeE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eORS/XIxw9GJGTw7kP7HLoRXo11Vrahg5eAOxBkAmu/5yUu00BkjD3SPPDxftTQAQ/VBeTtjIkK9hwRqHKx07ttPp0rc4NS3bkNFUDkjp5cXtq2VMr/fCP2vKaU8cAKBzjLhQCiRSo18KnbF2aDaZpowkORSGE8nZmSr5B2yk8hbwFRnz4hRzj4M1HlHMuNFT+p/EOcgGG7V/yWx902AG+WYJVHW6s9mwumK4olP3K9KuBybIDAfgRe5/+ZirdIgXwBwj/beVRAr771ruOiiVnIuJD6xUOAGKXYC4lKIQ11Sicffw9xsthS1Yt08fxSnz6aLoMLA895x0pzEdoyXsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PLBAhDtlPiXDeo0AituM74EqqbtdHp5juqYW3iDu1ko=;
 b=bOKgSlLrpZ/PTdGqDC6KYoZwjnBlA+WTY0MSlXL0G1rybiWvJjTHGSk66uQMOFSRhPtgTzTHKdXfVqhH5Q7ZNzcE6KjIzmbDGtgcQ8KSrGLRcSyKhEZk6N2tqusGogYvA2y5oYXiaqB+S1p197ztq3XIfJ5fOIbeT6iIIEHXwa/agBYc7gGuLbcOoP+9WYhBB3QWJS0/X7yiP4a48VtOOQim3OWiYSuYTgmGKXwKDMJiaGUkifuUvmPYaD9hU1tsQzkhMwtjAfqyzuVtodRsefkiKxOkvvzzzpmjl7OPt5miIh9J5boIIBs4NE8W3LDY9B8xuh1GBm2gB8VO+sFEog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PLBAhDtlPiXDeo0AituM74EqqbtdHp5juqYW3iDu1ko=;
 b=ua+XvAeEGSc5iY5vQbNWfuHupqj2owVb24XJ/3WqVw5qS0D7NlFeyz0vpLMTyMGlav1wUDilFDAHVgOQjyY4IfO1AaPsEs1pUI9BI9DcLkx9OY4cC9GqGBPZ3PYBcE29tx8Yrk+ui/3JOoDZxx7tqyXWUhm4GBrREScYbVkPMZ4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS2PR12MB285917.namprd12.prod.outlook.com (2603:10b6:8:401::20)
 by PH7PR12MB7380.namprd12.prod.outlook.com (2603:10b6:510:20f::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 07:05:12 +0000
Received: from DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9]) by DS2PR12MB285917.namprd12.prod.outlook.com
 ([fe80::d806:374a:b7:10d9%4]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 07:05:11 +0000
Message-ID: <434cb045-ebb1-fbe8-62b7-5a0260f5ac4a@amd.com>
Date: Mon, 21 Dec 2026 12:35:04 +0530
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.0
Subject: Re: [for-next v1 1/1] RDMA/umem: Fix pinned_vm accounting when the
 IOVA page offset differs
Content-Language: en-US
To: Leon Romanovsky <leon@kernel.org>
Cc: jgg@ziepe.ca, nikhil.agarwal@amd.com, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216082453.1212095-1-abhijit.gangurde@amd.com>
 <20261220092814.GA21659@unreal>
From: Abhijit Gangurde <abhijit.gangurde@amd.com>
In-Reply-To: <20261220092814.GA21659@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0082.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ae::12) To DS2PR12MB285917.namprd12.prod.outlook.com
 (2603:10b6:8:401::20)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PR12MB285917:EE_|PH7PR12MB7380:EE_
X-MS-Office365-Filtering-Correlation-Id: c271459d-a90b-4e83-38a2-08df5f30c104
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|5023799004|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	7+QYN8QFyaOygGlcOkygOgrQGcMboTVtVQJ5wQOUyPQYevoQuywCfbXT5o+71fjQh9YJd2z83mCW6tb8EX9a9+6XrSW3oqTGYXIboRDm/K6V/RPxnYGtOVSQ50B9rPK8oXap8kaTd8jm49DLV2oWPvnSDqcqksMnWbpjaqv6xTU6+pmh2kVUMZOZBTWzRldklJ4K7IaITUGWLMDbh9mUIl9l3xxe0vrD1jysB3gtM7k2MuWc9vqKonU+IiVeqySBoko9D1OecTTkTRCyPuNWXLaS8TJSn5f0m9v5r+AR6E+HHFajOnUdGWN23tLX0XC5S8EuqnOo1ND4ZSfimwDe6WZD4zw5DR2fxdUdd+wWYr0Ul9p3EffW6pC4nw552ZPUyVGOWKMOW3D/TmkFJBpDtBQDEdKSY821E0Hj+WKNLN0wAdNAeAl/Mvhd9paQlPY7C1xbKWmhXcajXE8VBh6tMJdhBIe3JHetXhBWrEC9Y5Tsf8/djyCqae5RXf0H6yv6IWUl+3LFj55nNaxI+nflWvhqPDVcqgk0rW9hd5U1iAMxyHr1Me57LJYAXDABhJo16n1pXxSDM2HDdrkwx4h29Gr+S8xjG0dapX927n9W/UbPqk/cz0eyhbqDmxYg/dWViuY7EWsdKtDzuR+MeqRQJERDUbWtcZiMCBVPydjmlpE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS2PR12MB285917.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(5023799004)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cEt2L3JFQms3MXNleGIrK25QWHJ3UU1YcStjdFV2TG1uTC9lVlJIMUd4YjRG?=
 =?utf-8?B?cWNaNHF1VnhIUlJtZFJhaWNxVC8raDByYllKVmVSWFVvalNCUkpENkZna1NO?=
 =?utf-8?B?cWNyRWt6d2lPbllXcloyOFJ6Q2pYcGpoR005N25Fa2paNXVoQWJNbkdYOEIw?=
 =?utf-8?B?eDBFeDNuSmhsMVBPQThvRks3OUJhcDRrRUh6WWhyR250SjJZVkxtZ1Y3Tlp1?=
 =?utf-8?B?dGx2K3hNV1FFc0krUDVqbWZaSXRoMTQ3QmppcXJMQlREcHRhZDJIQ1lsOWhZ?=
 =?utf-8?B?K2x0UHBWa0pFd1doRVo5SXlSdVFZc2dCN0gvYUlFRDlmZWdEc051Y2Vldy9L?=
 =?utf-8?B?NlhMRnNTNmRsV1lxZzJjOXJDNTFXeUNDMGxLcFRJTk1BaCtJaHd6eTk2Tk5I?=
 =?utf-8?B?SS9rUHVDc3hvZjRRcVFOTlpUMGI2NnZ1b1JMTFptZkNpQ0VqZUFGVWh6SnhT?=
 =?utf-8?B?cllZeGR0djhvaHRPamZudWRFWkt2VFc2TGxSdDBkU1ZlT2ZJVW9hdlNLdW5y?=
 =?utf-8?B?WExNTHY2MURIcUJncGxhSTNLc0RyZlRFQ3ZGbjNhQ09MUmpKeUlzVTM1V3Nx?=
 =?utf-8?B?SDNZRDZpYUVuNDlyZ2hwMDdYbVpYTmpDeHdSQ2k1V0M4VjR6cmtMa1BEUFRO?=
 =?utf-8?B?em84bE1uOXhTajgvSExmVkNvdVR0TTQ4SVdycURKVGRlWEI1YVhpVGsvam9t?=
 =?utf-8?B?VW5sdEowdjZlcFprNm5lMDJkYXBIU3duSWpubi91emYyLzQrR3M0UU82cWNk?=
 =?utf-8?B?T3VHQ3R4STZQL3NVQWhpdTlQdnArRktkQW9KNlNSSGdjMGJrMmtjd1pNQ0U3?=
 =?utf-8?B?MWlTN01aVG1EVXZHQVpwb2FNZVlHZlZ0WDA4M280bUkycnVxZ3JCUno4dFRP?=
 =?utf-8?B?alh3SVdlREgwOWR0aW9yTTVYbnVTNmlpU2JVS3I0cEZtUmI2SldtNzVadmJu?=
 =?utf-8?B?SVVrSzRwNXJQNW9yaTBaYTh2NUhyb1BQQnFkTXB0TmxScEtic2U5M05vUTE2?=
 =?utf-8?B?eUlsZHBoVzg0aGwrOGtUdVQ5aThsQUN4Ry9MUnRoc1VqSTA3bFNWYVU0dGM4?=
 =?utf-8?B?OWF5TDlnSzR3bjdFbWd0NURpa0JzaHFkWGpzVG0xOVB2bDlBOVo0eS9xSmJZ?=
 =?utf-8?B?cFhGaCtXeFFDWEVqSXlZaTQzOXNSbmhBWmc3RmRjcFZ4VnlKcnkrTWRYVTlP?=
 =?utf-8?B?eG4wZytadFlGU0FMQ0pZR2ZNa1duZnJvT1ZlYVE5dW9razltd3Vla3JkeW1W?=
 =?utf-8?B?QjRUNXJyU3lyZDNVaWdtN1p4ellwMktNTGdrR2JKUFh1dDUzdk5HSldESTF5?=
 =?utf-8?B?K2tLWVJUWWkwdStYaE83eGFkeDc0TTh5SUxJaU1wREY5VSt0eUpsanFEbmRk?=
 =?utf-8?B?eHYzR3hSZWlmNlFxT05sZWdDKzZ6T3V5eEpOcDFBOUVpRFZWRnlnS1BXdmp4?=
 =?utf-8?B?dy9DVEtuU1RnSFFDRDcrY0Fqb2VFNUpHdTNRZWxod1gwUWhwM28vTHR6S1Jk?=
 =?utf-8?B?dlc3RWVyREF2ZGFleldUL0lMMXYzVlY2cDdjQW5ncndDSFUxUVVsTnQwRloz?=
 =?utf-8?B?Slg3VVhkR1NZL2Y2M1RhazFVWGl3am9EdDVsR0FOU2dHTlh1ODlLa0ZmeElQ?=
 =?utf-8?B?TktReGtKUmxmMU16b3p2SzhNejB3VmNTL0hLZTNySXB4NFRyQUR6MldnRTdW?=
 =?utf-8?B?MnpOUW5ZK3ZzbVlUZ3F3cjRZMXdMMkgxZ3RNcXl0RGVtRWpBTzVSVEJxVlpy?=
 =?utf-8?B?cHp1R3ZGRVpFM2l3bFc0bWtXbDkzc1dSWVU3bUg3VTNYRzFpYXF4SkZJRGFB?=
 =?utf-8?B?dStWTFYvNWpHWHZ2SDNuMC81b1pja0szWTVVWnhFMXUrQm5XekVVK0xtZFRJ?=
 =?utf-8?B?L0NtK2g3NjkzS2hOUTBEaDJTTGhiR1hjTkMyYzNzUS9YTkZxSjh5WnAvNm9k?=
 =?utf-8?B?Q29DK1kyVGJKQTNzb284TlBSblZERVBKVVBTbEcvbldLcklCenpoWG1YR2px?=
 =?utf-8?B?Ym9vNUo3SlU4Z1habEZyNEh1ZWxoQ1BlWjhwZzdqN2hFZTJON2RQLzExNXdy?=
 =?utf-8?B?Y2xaQUZ1TkJHVDVFZFNOMDdiMnk2WFFnYUlZTk8vT1lEVXozU2pJaVh0TFlY?=
 =?utf-8?B?cVg1dVk5MGZ3VFFTc3NMR3NVVC9jeVp0eUh0ajNwS2VpbmVzbVVXbG9Fckl1?=
 =?utf-8?B?bUQzVzlOZ0dBVXk3c3htTUhOK05xT0hkVDBmQWwwSldqM28zTUsrQ1dBOHpi?=
 =?utf-8?B?Uzh6L1M4elJGL3NJRTliNFhtdXlFMlpobXFZcGh1dVhyTEdMaXA3ODZtS3JL?=
 =?utf-8?B?TG0xZmx2eC9DUzJxdC9vTU5XSTlMai9wdExucXhKcGgvd0Y5Y2oyZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c271459d-a90b-4e83-38a2-08df5f30c104
X-MS-Exchange-CrossTenant-AuthSource: DS2PR12MB285917.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:05:11.4363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZUdQ52w5AntiB4VT5sUSRZSTOZZcGMiSkqOFR9uhyByQO0/ymolAwRMTvRhuZu2cFU/8ITT3g+UDgGL2cXYFcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7380


On 12/20/26 14:58, Leon Romanovsky wrote:
> On Wed, Dec 16, 2026 at 01:54:53PM +0530, Abhijit Gangurde wrote:
>> __ib_umem_get_va() adds the number of pages it pins to mm->pinned_vm and
>> ib_umem_release() subtracts it again. Both take the number from
>> ib_umem_num_pages(), which is computed from umem->iova.
>>
>> umem->iova starts out as the user address, but ib_umem_find_best_pgsz()
>> replaces it with the IOVA the driver asks for, and does so before it can
>> fail.
> I recall that we decided to set the IOVA there.
>
>> When that IOVA has a different offset into the page than the user
>> address, the range spans a different number of pages, and the number
>> subtracted at release is not the number that was added.
>>
>> Drivers that need a user buffer to start on a page boundary ask for an
>> IOVA of 0, for example mana_ib_create_queue() and bnxt_re_setup_sginfo().
>> With 4K pages, a buffer of 0x1000 bytes at an address ending in 0x800
>> pins two pages. ib_umem_find_best_pgsz() sets the IOVA to 0 and returns
>> 0, the driver releases the umem, and one page is subtracted. Every such
>> call leaves one page in pinned_vm until the mm is destroyed, so a process
>> can reach RLIMIT_MEMLOCK with nothing pinned. The count can also change
>> when the call succeeds, if the device page size is smaller than
>> PAGE_SIZE, because only the offset into the device page has to match.
>>
>> ib_umem_num_pages() is for callers that work on CPU pages, and the pages
>> that are pinned are those of the user address range, whichever IOVA the
>> driver picks later. Compute it from umem->address and umem->length
>> again, as it was before ib_umem_num_dma_blocks() was split out of it.
>>
>> ib_umem_dmabuf_get_with_dma_device() used ib_umem_num_pages() to reject
>> a zero size.
> Interesting where AI got this idea. It is not supposed to be true.

This was flagged by a local Sashiko review.

>
>> That only worked because umem->iova is still 0 there;
>> counted from the offset, a zero size at an unaligned offset is one page.
>> Check the size directly.
> Size must be valid from the beginning.
I did not find another zero length check on that path, so I added !size 
at the start of the function. I will reword this part of the commit 
message.
>
>> The remaining callers have an IOVA with the same page offset as the
>> address, for which the result does not change.
>>
>> Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_num_dma_blocks()")
> Please rewrite the commit message to clearly explain what is broken. Include
> real-world examples showing what failed before this change and how it works
> afterward.

Sure. Will send v2.

Thanks,
Abhijit

>
> Thanks
>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>
>> ---
>>   drivers/infiniband/core/umem_dmabuf.c | 5 +----
>>   include/rdma/ib_umem.h                | 8 +++++++-
>>   2 files changed, 8 insertions(+), 5 deletions(-)
