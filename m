Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797143665;
	b=2rM3nu9WcciTFoERzqhjIjS7JMUpVxzyQvlpifxLrCKh+z1v9K7GgqEg09hKywLIAeSz
	 bPOGixt/ZhXvLVm3/mE9L6gtXBci19ugPTvrS1I6K+kxERoluZumt6d9HwuqEkRz+vHjV
	 v0q4RNoEwAg7Jjq0aGKLbonpfuiXzHX2D+VYzS1wAXjMjXOCckdLwZ6cbYFfdo77dF0HO
	 MPbKy1GTHA+yW3KaITDHLzoXDVqvspmF3nJpF1kpWKKAPiEl1ZrEJKsiMK6GfQSzgDj6f
	 b8qk/N1y34kXkg3CGG+uwiBvHF39Xh+NctkkTlqDInnynODGi+676+3bBrOfMuAWj8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143665;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:
	 Message-ID:To:Cc:In-Reply-To:References:Date:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZjweefzIr7RKhZqFgXgGuz8H6pm53znOZmDzULneZbo=;
	b=KeYMA/8FaqdfVe10pnHv4ZV7TeE6iimSTd/zXl+9LhleqG3fB8ZpFyN72tuadtrc/4V1
	 6fRO4E8IYWw+ARmAG/Bs8DWArJUrall2EsUJpIjBK/kr2X0ktgjEdHYshmct28Vaqayah
	 LT3+axdrlMqRDUt8FY4LwdYCXkV582AH8n62XeQ02bPu845IxPZgmRttCf+JY9eW70xWr
	 EGFYtC5ZMwUI6Ep0e5xVj51wlV7flXMjSrJyhs0LkXvDB82VgcGzBQR5H/Ms2Ve2zqXaj
	 wiPIweAzmeprIwUl6SZ6W+vado7ZBmb79fNy3WASbiNmYEnPaRHjFPjHytaydBsoDng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=loXbkiWN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.22
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010022.outbound.protection.outlook.com [52.103.66.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1AB606A327
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=loXbkiWN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hIV0X7hrSNRpU5RfP0k0P8O55BJkFvCarTcN0XPqMsxpbfJ85whIuMBdvfc/STzVtdIAHaL+AbteJWfPKOyZWOMMNBZ107hrPMZ4s9TJ9IyAEQz4a5ZfjjiOq6mczSlWVteczA4Kh/GSomqzgPkd/wCq+RBVeFBeFtlAtgUJ/+IyaOVW7NGUlVWXU918eAfywgHbDDEfzo5Zrb8FE5LKVMG9XpCvBTIpYvINk3oSHj/m4m2uXyby0a3C8J346PXu62pfwqClj4tqUJSO1iV4d4eS8sQ2Yge2hgdddnmxe0JBWprsllH5WM1pB+NjknqiBYfdix62S55SEzr6eKnMxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZjweefzIr7RKhZqFgXgGuz8H6pm53znOZmDzULneZbo=;
 b=FkI6caLLTiFkEJ7TlNUqPnzr12vAGE6mWPxXyqZHaP4ZsNp4a8O2t2ht4yoeDIiOBzM2Ul0A6ITTVdunj8wqD2KoOCbBYoTkB1x5/8J20KSQ+uPmjfK1t/FzgLHgv/4Pb0yH34TfV1XI5p1zUbHo74z3S2VaQFt4/4APFVD6/UOxZSYhlU+voGDDBYjIjKrMpRrdIuvYBd3oi3H8F485hekI6Zr182QLPjOOmQ0EGNmGv22UAlekAQkN0GmxQGw1K0MpMV+JpygtQjEaXfyn1XuskyVkt5VX9j95KCsoVlrkbfxuejT1iLjrK2UY/YiRye7tA+WFIfMGRlJ1RrIVMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZjweefzIr7RKhZqFgXgGuz8H6pm53znOZmDzULneZbo=;
 b=loXbkiWN7Zjmbqk5mZVtsR41+Vl0BDEAHBk3EtYWYwfISEuKZwj4TZzj9dvlrE/QF5O/zXxn3znLGBPWDC0g4VGp4rPwjcpH6IhO7VsJltUiOw/fU/Zy6wGIrhdaukMdhA+PRXSaFH8PEiN2CRkcuG8eKrZ9kyo4Z9AORq/X7NpnMxO/bKZUyvqT+Ek3zGzIPigX8C8xu02P51xyWGNaIGtQq1O/fdrG3t68W7pDroKebXR0tBt+IZirB6Xk6wfY14hofwsCfMCZkEwHC64oW19VdFNzo9nvG5dCWOswTUwNBDOHe/iQCnZqXj1TIX9bD/W6qDUnoiPu2FI+nc6O3w==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY1PR01MB10739.jpnprd01.prod.outlook.com (2603:1096:400:323::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 06:34:06 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 06:34:06 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: =?us-ascii?Q?Re:_[PATCH_net]_virtio=5Fnet:_fix_teardown_and_que?=
	=?us-ascii?Q?ue_access_after_a_failed_restore?=
Message-ID:
 <OS3PR01MB1025117AAB34B59A2E5453F7BE7512@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
	"Jason Wang" <jasowangio@gmail.com>
Cc: "Xuan Zhuo" <xuanzhuo@linux.alibaba.com>, 
	"=?utf-8?Q?Eugenio_P=C3=A9rez?=" <eperezma@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	<netdev@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	"Jakub Kicinski" <kuba@kernel.org>
In-Reply-To: <179709912283.3148.2725419786526743833@kernel.org>
References: <179709912283.3148.2725419786526743833@kernel.org>
Date: Sun, 13 Dec 2026 06:34:00 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0056.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::7)
 To OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <1e8813c2-778c-4cdb-a556-c0e9cfe67057@milk.local>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY1PR01MB10739:EE_
X-MS-Office365-Filtering-Correlation-Id: be267835-9ca8-475f-ba3e-08df58e31657
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|22091999003|25031999004|24121999003|5072599009|15080799012|23021999003|51005399006|25010399006|55001999006|24021099003|19110799012|8060799015|440099028|4302099013|3412199025|1602099012|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?QmdZWjRHdHo2MEsybzh4N0NWbkIxMkgvSXJsNDQvTkZxRmQzSHFnRUVRcEVD?=
 =?utf-8?B?UHk3MUlyRHFwNXpsWmRPZ05rRUhRcll4MWN6QzRFanE2TjlIczN4U3VseExk?=
 =?utf-8?B?WjdiNTlTaG5QMjlKVVR0Vmd1ZnNINytYUzhRS2xNSys1U3Q4ekU4NFNIeTBF?=
 =?utf-8?B?WURDeHppd1VBbXRsb3pXMGFGRHJiNThUei8yWTRkVk0xYzYwSjhnZXR0aG9V?=
 =?utf-8?B?bXo3V3JrZDhHWnI3cXRUYk5yWnhQUlgrdDZXMGNvUzg0MVA4Rkk5dzhmcHNH?=
 =?utf-8?B?OFNEQm9hd0xpQlVLd1JhdExXNURvd21OSDREUmdtS1FGQjRjWndWcFg0SWZi?=
 =?utf-8?B?TStITHFSd1praXh4V0FEN0tPNkpBQ0JvWWNxclM4UFJ4R3FQcExiMTVIR0JI?=
 =?utf-8?B?YjkwdFBYNE1WemdpUUxGa3JROFZhb2h4T24wT3ZwaEJ1NjRnQmlIS1JOWFha?=
 =?utf-8?B?Mm1INVRtbGRxUkIrYzFTelVUd0hSeWF2RDdxN3BUcUZ2NzNSYmVuNEtXMmxt?=
 =?utf-8?B?Qk8zUzdjRlUvaGIwbkRtMHFORFlVdmlnT3UrRjRQeDZwQURjY21pNllxZXNQ?=
 =?utf-8?B?TkY0bXZubDUvWHAvbWhFN2g5eTJ5QzE2eUhlNWx2RGhLZFdUK042ckN5VGow?=
 =?utf-8?B?UVlmeWZEd3FlWHNtanFwWGtTTW0rRVJXQUFaSGpVeWVrTFlZWW8wV0U3TGw3?=
 =?utf-8?B?SG5iUU9KZjBlQVFmdWlNaVh5YjRsQ2o2S2JZNXllcHNUMzgwMGtDdVZ4OEdY?=
 =?utf-8?B?dzg2cEtwSmVVUDdUcHh4Y3gydGZLNkM3RXgxdjlxUTFzcVZHS0JOREZTMW9i?=
 =?utf-8?B?M1lvMG84bHMrNGZTRTNWaFBmblB2VHoreFk5dllXOVBTVjhzWjM1S0ZpSWN2?=
 =?utf-8?B?VDFUODIxQldPcnNKbHhjL2V1ZUFVVHNGWWtRSXpJTmQwQ1Y3WHU4NGlkQTVr?=
 =?utf-8?B?UXdvWVZ4YlNRYUtLd2c4N3FBcnFZc29Fc2IyeTlMcnZyYTlKZnNUMzY3NDdD?=
 =?utf-8?B?TjEwcmNsMHZKRDhZOFNUNXFwcEl4bHpaMmppaWFZWFVFMzh1UjJRMFZ4dDFk?=
 =?utf-8?B?RkpaWTR2MWtLR2t4NDJHeGh1WUdpekFhd1FRdVNtekdtVVp2NmFTVUtGUFJs?=
 =?utf-8?B?TnZQekNwd2pjMEtDZWVyZHpjUGlyZXhZRmJhWXZHdDZ2SG5takpzTStNSUVN?=
 =?utf-8?B?bUQ3K1lXL3htOFVQS2t1SVFMT0Q1aFM2cTVNd1cyZFRCd29vcHBoRXZURFJI?=
 =?utf-8?B?RjkrS2lGZHZTcTliNUMzWjVBSjRzZ2hDVkxabVBhUkVSNW5YSkpIQ2U0M29J?=
 =?utf-8?B?dm5ITTY3SURjbW1lU0dFcUNHWHhtQmhyRExJVDRnbmorblpBQmJkN3lBeHo2?=
 =?utf-8?B?cVo0TDdsanY2NFozR056OTZMd1dvM1hLMUV5L0hjeVgyVlpKVmwvejFBc2J2?=
 =?utf-8?B?dnRmOVpEcGluKzhNQ1ByTjJDZEFlUTAxM2xnQzczaFB2QnVoWmRBZmNXd00z?=
 =?utf-8?B?a1dwRngzWkgwdXQ1YmgyOG5tdEVmQTFzUVh6WDVsNHhHZW0wTVBtY2Y3UGdm?=
 =?utf-8?B?UzFEQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RnFKRUYzWWR3ajJ1OGVPdjA3QVAybzBzUG8xRktIclR1eTFMOWNTTDhPWnJE?=
 =?utf-8?B?bERSU1dRQWU2WmZIandHS2NSbmNDdEJMV2VIc05nbTRFc3NtL2hiY0poekRG?=
 =?utf-8?B?YzhLYXVrR1ZaRHdwNWNlYW9LOW9yaGVKZ240R2NwczVEaWpFa1h6bklnUlFX?=
 =?utf-8?B?dTZoRytmL1hvNXRJM1p4STlJbEFYZWh2UXVoZDAra2VrL0pPeFYvSHIzQnpn?=
 =?utf-8?B?QkdEUDdqQTJUS2tudlkvTFhvNGRWOG1QbW1xMk1UOUVtTUxKYzV2bE10Qk53?=
 =?utf-8?B?NElmVzJ2eElyZGdCekVEcHozdWFvSkFTNnk5V2R4ZDBUNlRzc1NlWDU1cDRJ?=
 =?utf-8?B?NTdUdGpVcktjTU04MS9IOTZCa3lkUURhbjN2Q0FwRlNmemZ5cXRKY3BQK1hZ?=
 =?utf-8?B?UXprQVdLbHRPZUJDbkR5TTJmU3lHU3ozL1EwN0tpSTJPeG1lblZ5dTJUREF0?=
 =?utf-8?B?N25sLzNmdWswZkJxQVExcXlZS01BdHRtNXRwVVZHN1VEdEdSZ2w4ZW15Z1RW?=
 =?utf-8?B?cSs5MEcxQm94TllIcmdrZmlTYkdVampxSExscmZ2aHhoTzVYcUU1WkN2b2F0?=
 =?utf-8?B?OUhSK0hqZUdyRnZtQktncXVJL3VGWHVvU1hGUjR1VXc4V2xOY1lER0Nyakp4?=
 =?utf-8?B?eFZ3MXJrM20xUCtPYjd6d2pQTW1tbXlLNWMzSTIvL0Z1Y0VOa2E2SDBxVmtO?=
 =?utf-8?B?SEUyTjcxcm9zdG03azI0K0JrUll5T3E4Yi80RFlpVWl4QTFIMWdmaGsxdjBx?=
 =?utf-8?B?eEVUc2trMCtZbWRtVGowYTkrNjFMWkdVL21LckN3NXRIYzhjM0xRQ0FyWHA5?=
 =?utf-8?B?aHkybkhHUkZhaEtXbkZ4OE5LTHlnb2ZqS3RoMHB6WmIvZmtlN1EvNzR3REsw?=
 =?utf-8?B?ZlZXdUIvdEtXT1RHMWc3Q2pKMTBPSTZmY05tVnNQQmQzYk8zbTM5ZmZpWTVs?=
 =?utf-8?B?M3NCZTZiTC9KTTlweUxBMUJNU0wrZVMwNUZFbVlmeitVb2t3S2JaNGsyamZz?=
 =?utf-8?B?SEJUcGhZM2x5VVFvcUlrcytxdGt1bm1iMjcyY0dNVDVDZUR3TzJ6VkhtZi8x?=
 =?utf-8?B?Wk9nMzBZK3BmYzlneU84UEp4WWlQTityR3lLNFBHcTlGbnFvbkhFQWpjaWwx?=
 =?utf-8?B?OFN4amY4WFJlM0FaamlFeFVlMThtcFdhSGhMZ0tKWjNKQnJEOXV4eTJmc0Ru?=
 =?utf-8?B?QU56UC9yWE9XbG5pTFFQZFRRdTNuYWowSXJKS1Q2RE9veGRJejV5ZGhxRElN?=
 =?utf-8?B?RTdaUm82VVBibVlrcWNCQ3Y3aXFuU0FuaXZBL25MOXR6ckgrOUZKZWNsSG5D?=
 =?utf-8?B?ZHlZeHltUnFOT1UxYmphc0F0OWNZRVAya0NqdmloZDNQSUtuYVNuOTg2aWhl?=
 =?utf-8?B?UDc5STNZak05WGhaZW9GYXV0RVN4WC9MY2Fsc3FyaW5kem00S1grcnIvMVIw?=
 =?utf-8?B?VS82cStuNnpHei9QWXZSdjdURlkwOGFBajVtVXcydldMYUdhUll0Q3l1bzI1?=
 =?utf-8?B?Um5neFQ4M2hOZVNhd2VZTmNMK1d6Rm1NeUdIS1JmR3NYdWJwSG9qSWlpTEMx?=
 =?utf-8?B?SkVjWFFaR3Q2STF1dmdhWUxwS2ljSGJ5TDlzMkZYTE9rL3BVckQ4UnJhWUVR?=
 =?utf-8?B?azFiY2lKUVg4Zi8wMnVhZ3FoSC9YaVNJTHJUTnhRVW9pUWU4ejBWSEoxd3hj?=
 =?utf-8?B?Mk0vK2owcXpDWWk5RzYxaTE4WVBReUpobU0wM3lzemFpOXEyVVhCaDJ3V09N?=
 =?utf-8?B?TlFPOU9xN3BBbGg2WEFZUUVaUkRxL2I0aHRqOWhSQWt5NlpxOFNGUUIxZjE1?=
 =?utf-8?B?MTRFRjFpbXdQUEtLMlJiNER5OUFyby9wTEFCVy8vcWxNeGdxLzg4UTlMODA1?=
 =?utf-8?B?a1lCQ0o3SGNKNWs5ODFNdDEyUmZWWnRteGM5eHI3NGJNWlE9PQ==?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: be267835-9ca8-475f-ba3e-08df58e31657
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 06:34:06.7825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PR01MB10739

Both real, fixed in v2:
https://lore.kernel.org/all/OS3PR01MB10251117FA7F17F9A35C844D4E7512@OS3PR01=
MB10251.jpnprd01.prod.outlook.com/

Sashiko's other mail (virtualization only) also caught the read order in vi=
rtnet_xdp_xmit(), fixed too.

The XDP detach one isn't new, see the v2 notes.

pw-bot: cr

