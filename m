Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797509925;
	b=y66Gqn6wHTIKrZktncBmr+SWyRBwiGImsvb1FFXWtsYVeEmpwD7QO6FfzrsbtqgCatqB
	 x3H6ZjSB8KWLQTNiqiTdNVEpHns5jjF997GWLWF0UdNYL2oX4LRfxyI1LqcynBpvPuWYa
	 YcU092TNVfU75Q79z0h6hG+WQNJeQ3SEeS8puWuajL7W7WwK7TgksiVqEs2C431voSyNg
	 zoDRn9/sKdE0nkLEO5qXyRaHQy0xJHXya6xYy4AjemUkSLhH8RDeXxtUZSyZzJ7QzYFXB
	 YVpf1udF0FV4vnG0nT3IJo8gJKkd+5qUPcrU/B4OVj9oHZVNQe8N9m4fMLsiNp4pZtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509925;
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
	bh=tmkoz0AZv+8fd2gbJBIheIgULmHOXEpYgLv1QX8J8n8=;
	b=5fHQD0oEvaMzW4WdSGdYsmKm3R0PevA0/x+Oqtoc+4s0uCVA7KZdyyajku6yhHSAB38g
	 9sqfTJet2iYgtXa87jvLR/3Q4znnFNONCCAWatPsWvyP0OM476AljnTJWD0ZLGV2v70uO
	 x1pgSYs9R845RlfKIzqAv3v2WDjT9ysLcE0aC0HHw0axGzkBI0FWN6MXP8m5R6NwuL0pf
	 xpc8OkJNYHxC/HuLyOq9MYTQ0JsYDO8k8BzulXugN1pCL138kbed2OKt0GlpN8Z2zhLEf
	 qpsbkrAtNbzgu4TZelQRTyJlq/9iGlCkrWuXCQA0gYPAP+S7+msWtKxkgdZ7TuRVwXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=JyoqIaEa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.0
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010000.outbound.protection.outlook.com [52.103.43.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F0B606A32D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 12:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=JyoqIaEa
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dWTmbTImifsRslJWDQCmMC3J/5FIqrP906csuNlxN8ruG3C80jFl6zbZyds+Uj9EKUw4qdjOM/3xhMF9e3rBUVgzqKaMmsM0DqmVvY9fvfz16QFhF9e0r4SX6B6N3AwY8zoUHcunWru0J6yvuMIDOS3w1T4InHyldZlydAWKs9CVyBuo4NpMzC+Uz3pY9RJMbMjYEmjHd5QFfjS7sZlglMOLHHThAVAeJSzy5C3L6IXKicWm0hOK3NUEVZ8AiadgyRJZmC18IHlmuotuEQAkP3CzWNEMjgzQx3kZcQBZdYxRnnodotCxpeKn3vEcQ7bJHEWwFbqzeTt4b4/xevSepA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmkoz0AZv+8fd2gbJBIheIgULmHOXEpYgLv1QX8J8n8=;
 b=EL9/2baxzqWm+TaQntPPWRTyCErzzs0bnrP+lmeCkBYuxIubvimgp+M5Eo8FJ30W/buY9VL6Tnl58Nv1rcOHNCAUUVyCXmeOIMh2rSCu4iaz275qJyb6QaVH73f73IGIZNLZ3/09+SaDy0xjMWbKFrWCHsQQVQ21IQOezGPdoAP6NkUvwuWim8anoUAJoEHhQhK0ZIrqJfc+icXv79TgZYtV5QufaQQ6QTkA4b2ievhpdjSY2vKH1k81WBv57BL9gd899TduHn8Tvq1pXR9RBQ0KP0FkdrtyMsopXINfnF5SdaArR8IbpoQZ1jmP6zNyyJMkb4a4mlItBfJVouZXfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tmkoz0AZv+8fd2gbJBIheIgULmHOXEpYgLv1QX8J8n8=;
 b=JyoqIaEak8QEqpDKwdnM6mG5Y+6kIXNiO7WhUnV92m9Gk6jBaAtNZ4np9C5c2UoJweB/NELdSDJ0sSE13PKStI7HGKU/npsJiOUzIIVF2PZ1xeh8JtDntwVdt9U0IOim0Obt5NcA2nCyzacYePqmAmQsxjcArcrCqNKuosBJNeB9HGS6Vwu41IJ7qGAdULOAlgYKuyeCeIOmnFzPKGC/w9fNtjFm51aoWQj59gUuNt151T5ucXMqwCVG02BK2ksL5x/KYjKKXG6ujI/RC9rG+SS0xRYn/kEC3F+PO5B8mqXd9e9jj6maTMHsqG16zQN8VxglBadCcu7fTTf/r8Lsiw==
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com (2603:1096:604:1e1::9)
 by TY4PR01MB16893.jpnprd01.prod.outlook.com (2603:1096:405:335::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:18:39 +0000
Received: from OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9]) by OS3PR01MB10251.jpnprd01.prod.outlook.com
 ([fe80::7edc:2a40:7b8f:56f9%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:18:39 +0000
From: "Jiaming Fan" <fan.jiaming@hotmail.com>
Subject: Re: [PATCH] vhost: properly report invalid HVA in dirty page logging
Message-ID:
 <OS3PR01MB10251785149A4554B5E416186E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
To: <kshk@linux.ibm.com>
Cc: <mst@redhat.com>, <jasowangio@gmail.com>, 
	<eperezma@redhat.com>, <davem@davemloft.net>, 
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, 
	<netdev@vger.kernel.org>, <michael.christie@oracle.com>, 
	<mjrosato@linux.ibm.com>
In-Reply-To: <20261216213207.455768-1-kshk@linux.ibm.com>
References: <20261216213207.455768-1-kshk@linux.ibm.com>
Date: Thu, 17 Dec 2026 12:18:35 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: TPYP295CA0033.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:7::17) To OS3PR01MB10251.jpnprd01.prod.outlook.com
 (2603:1096:604:1e1::9)
X-Microsoft-Original-Message-ID:
 <a4cf0857-5b20-4a88-9f6f-5d3ae5594077@milk.local>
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
X-MS-TrafficTypeDiagnostic: OS3PR01MB10251:EE_|TY4PR01MB16893:EE_
X-MS-Office365-Filtering-Correlation-Id: a06c3188-3d21-4dcb-a5aa-08df5c37e1a3
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|51005399006|25010399006|55001999006|15080799012|24021099003|5072599009|23021999003|25031999004|22091999003|12121999013|24121999003|6090799003|41001999006|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TVFjVExYcXVPMnpXMkliYTZPWGZMdkFUa2x1RXdrdncrcW9RQ2g5azBLSHBM?=
 =?utf-8?B?YW1EU1VRNUozMDFaT2NLM1J6MlhzRnlGakY0ZjQzUDYwRVZIY0tJZWpYYUNz?=
 =?utf-8?B?Zkt4SUljMGZ4Y0lFOXRoakkvVHo4RGdWR1FQdm83aXY4TWxFdUlyUHVyeVVM?=
 =?utf-8?B?THNUeWtwK3F6QWkwenpndUNaUkJsaEpyN2RXSGpnZm5BdWpFQWE2QkxrdmFz?=
 =?utf-8?B?MmxUcWx2OWJXcTV0ck9hK2lPTjRDaldXbDlOSjhyQldqTHZQTlNOWE9heUJp?=
 =?utf-8?B?Q001MkdhZExrZU0vS3VieGZ1eE1aUTgxa3habTVrdGp6MHViR0MyZEY2Z0tQ?=
 =?utf-8?B?d0o3MlJjaHBPZEtzRUNqaEJFYzBOR2hnMmdaeTVYVUJTK2xiSTNkNjJmY0F4?=
 =?utf-8?B?aFZRa3BPN1RZamsvQlYvbjlzczlkT3RqVktJdTdSR0Y4c0UxK3ZzMTRPN2RX?=
 =?utf-8?B?K2N0NkRuR2VkUVltYTl2K2hSeTFqcWdhbUQ5czFoWXEvZlhPTThmUXRPL0Fy?=
 =?utf-8?B?Z1VFWGVIUEhJTDluMGNBN1JEMEFROGJFanlxMm1VRFpaT1ZKbXJRK2lJQ1Z3?=
 =?utf-8?B?SUlBQWpDUzI1ZFllYmYwdE9pQ2oyVE5SY3YxSGdNVW1TZk9xTEZzZVV4Y2dB?=
 =?utf-8?B?Qm42T0l6K2RKZmg1V05abytUWmNGaEUxNkFwcmtqajFzeVBiZHAzcXFuS3RU?=
 =?utf-8?B?ZFByd0xDVTBvdnhGMDNFZDEza1BXdHFMS2lMVVdmdDhlaG9OMUMyUksrbHIx?=
 =?utf-8?B?cjNodkozMWJNeEc2cXJiMm9PRlFYQ0xuampsYXdTSnpnVE5jZGJRR1lkL2dr?=
 =?utf-8?B?R2Q5bnlkYkFQTVJ4dHBFeDE3UFhndHYzS2JZdU1WUEg5TWZwRHVFelp6VTlZ?=
 =?utf-8?B?VXlpK0xXenVzbW9hdnYwc08yQ2hEeHUzMWIrNytsaG5zNXdBTW5kZVBZR0Fz?=
 =?utf-8?B?ZlBVTXI3VW9RVndUdVJuUXZ4aXBBR0ZkOWxWd080Yk5kWUJvemhCTmFTaWdJ?=
 =?utf-8?B?S1JXZDdJYzU2M3dNSkZNcHN4QU02Sm03US83TVEyMlFPanpLdVFlWklid1pX?=
 =?utf-8?B?c21zeC9KTE41UW5GS1VYN1BqZmJWSTNIclVMTUUreEFjK2p0RC9LazlNNlFy?=
 =?utf-8?B?WFhBVjNjR3JaVnFzNnh3R1h5RFdtYVdGb1JwSXUwOHFqZ1FkRVd2YWhsT1ZI?=
 =?utf-8?B?dWVhRmFlUUk5SzcrbW14MGR5QkNndlNpZXdKWXhyRzJybEM1WFdvdVZjNGRh?=
 =?utf-8?B?YnlKYnVzMmxLekVqRDg3dk5PZVZteERjQXBBQ3Boc0hKcVRpeHBBN2pCcjVY?=
 =?utf-8?B?SHk3UUE3S25LdXBvOE5zQzF4Ti9HblNlTVRTdHpmMFZrZFJEdUN6amZBWDFi?=
 =?utf-8?B?by9qSThzQ3orMkZVaTQwTzVtZ1diOHRqTkFkQjlrK1c5aWFEeThZbHRXOFlp?=
 =?utf-8?B?c1F3TmxhOFI1SkdiTXloRndWckxiWE5yQVB3WWtleHpGV3dJZVRUdjYzbEhU?=
 =?utf-8?B?WWNGa21sbkU3bGt6cWFscUpKT1RPM1ZSM2Nma1oxQkJrSnZEemgvS1FpRzd3?=
 =?utf-8?B?aElBQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eStSVng0aFhjZTNZSEg4NzgxZ3ZwaUhxVldURmprUHk3L2VXMzlXK09UdHZy?=
 =?utf-8?B?S29NbFRFWW1YQzMrQjVrMjBjNldpN2d6b0hvN2k5N1k4QWlZb0NyMWVqNkZD?=
 =?utf-8?B?QUo2OUlkN2VDZ0ZwNUNjaVJnL1hYRXJYY3BJQnBJaVhtbXJESE90RCtUVzVm?=
 =?utf-8?B?SVpDMVdmV2IzQUM3WVNrWU9lTjh5QjZDcEZhUUVlMUVZUmN2d2tyUS8yQ0ty?=
 =?utf-8?B?QWYveGcwUVpka2RNR2c0SktKMkpMQjdQZ04rT2x5d3N3a1lpaFFzOVFIVEc3?=
 =?utf-8?B?cHBGMHQ3WUdRYTdGQzZVK1JhRnBvT01iRk1SVmtWczdoTmsxTTc0T29OcVpO?=
 =?utf-8?B?OW9FOHRUUk5Rdk1iV0pOcWZMN1VsWWo0WENKZ3hKWjI0SG1YNmF5eG03aUR3?=
 =?utf-8?B?UzN1UlEvZDJXTnhHek9ETVU3UlhHTXRSais5bHkrSXdsZzI1d3JCMHRkVDRr?=
 =?utf-8?B?aitnSithS0Vzb2dNODlWaEZhL3AwQWVVNzFZOXE3K2svMW9mSlNQTWxpRkxr?=
 =?utf-8?B?MHhWUXhnUi9iQmpuZUc3bjRmNE5LelNMQmEvZVdmdGpjY3Z3L2IvcmtUTTdr?=
 =?utf-8?B?TktvbVZ2azd1Z0U1L0pxWXZTNmhzcGRpTmZ5K2EyU0dkaUZXdDhmaWhyVkcz?=
 =?utf-8?B?ZndCKy8xVTNzbUgzMlF0ZVljQm55TkxhWWVtWVB4NCt0WGk0RWNmUzB3Ukky?=
 =?utf-8?B?OTJjS01EWkZIdjU3Z0VxOXMzWE9wMExKb093dUpzT1EyWWZhSGd0NzFSeVU2?=
 =?utf-8?B?Ymg2TjFHZEJnMGsxeC96a1RFWGZGSUFkbWgraWlPcGVxYTkzZjByMGI3cExu?=
 =?utf-8?B?VFpqdVE1UlRVRWFTRENnZTVlRE1uNVBraTBUS0VPc1BZQjIySHFrRzNGaXV0?=
 =?utf-8?B?djlvTmRtbC80WE4xU29VNnVWMUExODREZkRUVDZXcDZiVE1wemhUUFczQTFU?=
 =?utf-8?B?WERPVHF1ZTgxbWU0Y3lQdHA1c0F4YTViQ1RVbFpVaWxtWnVkTFZXT0xUR2Ew?=
 =?utf-8?B?Q2h5SWZpNC9OS0dBTTA3c21qRjZaeTB6VGN5OUJDWGRTTy9qWDRQR1FJKzh4?=
 =?utf-8?B?cEdyd1A0M0h0VXQ0bWcxUE00b0ZtRGRrOElkMUxvWmFRNG5PV3ZiRkI5TGFl?=
 =?utf-8?B?RGE2bloyVU9OYmIrS0VIbjVpZ0E0TG9CTHE1Y0s4Z0NXWUxvU01KNjIzUDUy?=
 =?utf-8?B?UTREaytmRlFmZGR2bFZEK1pCK2ZPL2s2WVp3UUVQZkM2NkNxdlVYMkhJLy9T?=
 =?utf-8?B?RkorQkFCbW5HMHVHc3lEdW1LVHMrT1Y2L3hMMGZra3JvQnBhS3NCLytRM2JY?=
 =?utf-8?B?aHdTQldSRFVxaEU4QU1FTEdtUERCaEV3QSsrNy9RWnprTVBEUCtBVDhUMk1t?=
 =?utf-8?B?dStBNzl3RTkxZk5LVU1Xb2JHUm5pWGt5NWNiaDVEeUZwdVNnRHlpZXNSbzlW?=
 =?utf-8?B?RGR4K2pDeC9JZjcrT0k1RFhHUmJDV1hSclZxSzM2Y2VneUdGV1hUcjRhSFRl?=
 =?utf-8?B?RGV5d1FteERJdEJFWUhXWHNUV2QxaDAxRlJyeTlIb09pWlRKalgzeVgwckRE?=
 =?utf-8?B?eE5vVEFEL2NzeUFNRE10a3JDOWtNdUQ0aHhQeWxVelRmUFV2TG11SzgwZ09z?=
 =?utf-8?B?R0kzZDFnM0FLNXljTmI3Z2hSZVRFSnY4R0VjNDNKSHd5OHIrdDhteHVPWXds?=
 =?utf-8?B?aXIxNTRsU3dYeUVCLzQyUmNnbjhjZHU2VVloaUhSNWNjLzZCcDZEaTZpZEp0?=
 =?utf-8?B?V0VNWTA1aDZObDZCOTBBd1g3eUMwc2NvQUtHS2p2MXJzSGllbE13NEJpdTV5?=
 =?utf-8?B?QU5TRCtLVmFlTmYxZmkybGRJMnBTbXR1a0NMaUdMRjl2eS81QTF4cm5rWG1k?=
 =?utf-8?Q?t7Fk4td7KO+5C?=
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: a06c3188-3d21-4dcb-a5aa-08df5c37e1a3
X-MS-Exchange-CrossTenant-AuthSource: OS3PR01MB10251.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:18:39.2298
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB16893

I don't understand what this fix does.

is it simply fixing a return value that no one is receiving?

maybe this cannot be a bugfix and carry `Fixes` ?

> The inner loop intends to check if a HVA falls into known memory regions
> and return -EFAULT if the check fails. However, once one HVA has checked
> out successfully, failed checks on subsequent HVAs fail to return -EFAULT
> and instead silently ignore the HVA and proceed to the next one.
>
> Clear the "success" flag at the start of each iteration.
>
> Fixes: cc5e71075947 ("vhost: log dirty page correctly")
> Signed-off-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
> ---
>  drivers/vhost/vhost.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index 241a2e2a6e24..5f8c5df01218 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -2589,9 +2589,10 @@ static int log_write_hva(struct vhost_virtqueue *v=
q, u64 hva, u64 len)
>  	struct vhost_iotlb_map *u;
>  	u64 start, end, l, min;
>  	int r;
> -	bool hit =3D false;
>=20
>  	while (len) {
> +		bool hit =3D false;
> +
>  		min =3D len;
>  		/* More than one GPAs can be mapped into a single HVA. So
>  		 * iterate all possible umems here to be safe.
> --
> 2.34.1
>
>
