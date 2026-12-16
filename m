Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430261;
	b=1CLymNzIvTJyjmfS5mGrRwdq7o0BLXOMuCZCX8HasWMsk5xE3YOBqHUXbtNqNtc1cssi
	 OJya93dvIHxXjb1WtDXEvs2eRXk4qETZgj10h0Bn3esPY3eaBE6DqV0xghiSFvse9D6cj
	 kSjxh92Yo7Tnzn5Fh8cro0c4B4gWpig+nStCsxgTaVOBLRt5VhLmFqTAoT3NBAS0JwbYF
	 Ax2Abl3T1XKp5ZF+bkIFqA45XcEwmIPReLgXvX++XunsoG03gaBTGy6xLMu/acA79d0j9
	 xO/FL4MSVjBRQRkuWOXWfKOv8AH4QfRGcrajx65InC/8rm6zJPwOl4XtTHVR1Se9Qhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=kLfMjT0AX6qSQ7ayUa8SSIBWrJqvcIR6GmOMwoOg9U4=;
	b=oVauuMnaODr2hagmJ3otQoYp+/I0eB3rLWxyj+hyqdQR/SKNqetNaU2M6mz27RpLSkix
	 C7k4TgSkNtDfSi8XPxjgh8ceRP8VdOrvWNV9aeIjhqY3upcstUl+GxOlDVFOkrUKx3xto
	 3scIzdKDC3iL+gOoPDXwjZu3Q/pF95hmPjmjX19831xQBxEBiCJlgLaH69dhAbU7LZOu3
	 pZQQVK5dvftyiCIWyK//W1gdhU24VoHEMl0OlvmKvSMO/qwkORE+kVH5H5X71ixXyUkfi
	 YHJkmK/R+7Jxh6WLv7zDtZc0IKem/4Yuo8slcttumVq60BF/H9xvOALblUr3vF9nfng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpB2rPet;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD55F606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 14:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD55F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpB2rPet
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430261; x=1828966261;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=kLfMjT0AX6qSQ7ayUa8SSIBWrJqvcIR6GmOMwoOg9U4=;
  b=PpB2rPetSHiA1KH3MHWW0THTU/kxiQxkQLV4og0/06feA679Lx6zxsQs
   jKSccvgxyVhDi2kApgbn8lXqMhsBMvW4UNA8Fquzpc/fJm/eSJvTTQ+sC
   dEyB+nLjvy2qvQW+ySPN0geVB6zFPpTCEHnXV6OdtEpeRSCxNTv7dMIdZ
   FY1ls59vi1yW6nYokerelLw/Xmrtl6XbTSoLdYMfNbphy8JB2GfTvu08E
   zAVHMmqS10yMhdD9kaQgSUlJamwBn/ILWIEFOpPW3XWY7uPKFst3cItVw
   +pqEcOnSmJYbG6VftyJ1wy6S41hrO2QTOamMvP0pjRZFj9pK5c5s15avg
   Q==;
X-CSE-ConnectionGUID: HRqO9d+dQJavYMm3C8t/qQ==
X-CSE-MsgGUID: PRCdpUIjTAahEN+1Ei4nbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6378928"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6378928"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:10:32 -0800
X-CSE-ConnectionGUID: 95GPk2v4SWCpuYyCNtDLCg==
X-CSE-MsgGUID: RYSoIDLZTviRl+1AbluDfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17119991"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:10:31 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:10:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:10:30 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:10:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yHjkm6+Hevxd3ZClq0n4XOU4Ws9ohsNov36XHcMnSa2U4c3eBe082qs8LWS/OU76JJBTL/Zw7y3QmR1g7g0IADhzQ0gmmh+K1XBYbhilUYCZyqHUJHt/QpjVRpHKFNigqBgL3RFzK1exyNp59CrKTPbhAgwTjKZD4oRvv/WvUTbaR1UfLU3F5zoLaqMRbQax164wkwdFOH+a6iSJ8+T6MAa2tWIayKHJ4Qi1u3gH454HNqEtSIV4dghWTJhqK9hdhYzYo/TOovU58pPWQIL9kWFSrqPQyJKWGWTdZSHFq/wWvzaEnLRE+YAXbsNx70Q/i3zFp/UB9u+z0nOCA1ZISA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kLfMjT0AX6qSQ7ayUa8SSIBWrJqvcIR6GmOMwoOg9U4=;
 b=uxziwoG3MRiDCWvEal+ZZiOMv0L8I2teO3XYqi1T5JYt/D1OtojOXhHLIYQ2hOTg0nN5+dbavSKiiAkEqkJFzsyZV1VHXBttSlrwdKC05/6asOZhKKP9Ti7RFSeUaWNkDOdRvLRD0WPJ4/d4PkLgKL0qVW7ZCVpiTuVG7nHBuoDbIL6qsN4r2BLjao1bVYKYgiZL4+NNZYiGBqMQ6ShcGa95ABJZAZpcv3OAmSFDrJdyHooCOmDzfbnfKOC4gcgpjpRLIxUOA2CJnlDwXrmtrbYJPfG+BCXrcxyunOhmFGXQzhPllk8eyn3ygsPp5qJ0w0ktnZ7hZNbnczSEFgr2yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CYYPR11MB8307.namprd11.prod.outlook.com (2603:10b6:930:ba::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 14:10:27 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 14:10:26 +0000
Date: Wed, 16 Dec 2026 15:10:22 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <mhonap@nvidia.com>
CC: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
	<linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
	<linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v3 6/9] vfio/pci: Split the contiguous access out of
 vfio_pci_core_do_io_rw()
Message-ID: <20261216141022.it5wv5c6dncqp7xv@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-7-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213185557.4160807-7-mhonap@nvidia.com>
X-ClientProxiedBy: WA2P291CA0027.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CYYPR11MB8307:EE_
X-MS-Office365-Filtering-Correlation-Id: d592a165-8f2c-43b7-85cf-08df5b7e552a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|261021123027099003|10067099003|261102123227099003|261026121527099003|261102130727099003|261021121427099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: bzil6a5OeI/XVCkDoGynTQTvSWY1YzWk5iZggzYNrJQWdLR839JW6040ZiKGhAeUnMxK7b8fpvq4GlkFvZL9SlixxA5NxWx6/GyJt6wJHop0Sv/YC1Vv8IEcZO1+3dMPPDa2YsmVXXQyuPgA7XmF9+lQXdqjClEJI3wirpDImq+HdIJo1086Du5G+Yp8cyEXAw1lXdNikyzXC7MVQBRSXY5KE67zmjMv3g3eQlG48Pg6xKISSavzWAR+FjVxSvIJD9k0wtc7zLkyXORLfe7sBUzWQmsBoGEBsKQuHBi3ZHeHWelxeIRY8H6wql6sU+K4DHxvNVnv6zKfkIGphpbOwNp6MGHO6t6qeZQa37YTa+MO/5LAEZVJzcYyksmaSJOaPI2SUKvFEvNFCDsCnPeGDIlqdXGFAYt+7/Lgtrd1Us7z5MTNtaszSFnjXAeFQANSD9rLrJkbfSKcHEc8oIU3z1XT9+mUN6D78POeexbOqG3JK7wvAxikM5QFT1aRmi8mTSdgftxKKdyXZ/OdrplGw9+aw3OAyYftR2/NT6gY1hzbg+bzYAX7D7JWZUiXTiJjV+z84f/gceT2fuE76WXJIhxEGWFokFtxlxaKPMvvYtj3JLO4u1aQEaIDMjQ5BuOp7JYMAwptpqfjcA82KQasqlDAOdKCljaPomC4BLzYrOE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB8039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(261026121527099003)(261102130727099003)(261021121427099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cWRKZ1d1c1drRDliNmRwcVg2ZlBQMHhtYXRBWkU2bk52NVc5bHNrZ0JkcWZi?=
 =?utf-8?B?Zis1RzFyNGFJWEhUdFE3UE5EeG5lVCtvejVXdWVQb2ZOdi9YdFJTWnp1SVBS?=
 =?utf-8?B?aGgrSnFjYjdwSkdPaHowQ0NNalNFc2JRUG5Pc25VaFVISmVIMlFHN1hzTzVq?=
 =?utf-8?B?ZklWcVd0blJPdjNPN2pXVUI2cWtCVFZsL0RzTCtIWVJ0N2dOUk1ja2tBM3pG?=
 =?utf-8?B?dHJBMVBUdFlVNzhEMnlJSVFTWldnNnZRMTl6VnJ2emxnWkd0SzBkRWZXWDZp?=
 =?utf-8?B?aHB0bDhLL2pwWTZGOGgzZVYwSlRGeHprdnVFb1Q2REJhMnd1MllQQkxHSVdG?=
 =?utf-8?B?VklYYzZRbGxVQjcxZGJKK2lTZERCRmZMN3RSVUJtZDVhQ0F6b1R1VWRXTExy?=
 =?utf-8?B?WWNOdVlIaGdyakZpTWhwdlhmVkxZMkVRTk13Y2FDaUNuTHVia01Zc2tsMysr?=
 =?utf-8?B?K0VHeHFEUlhUK2NveXM2NGlBclNtTXJSOFJRNUJUUzhLMkJ6aDhuN2VvMnND?=
 =?utf-8?B?RzFhdmZUMHRaL3ZuMmFpTHNGNVB3MXZJMWhCNG9kaE1HS0lXSURJSXM4Q0N0?=
 =?utf-8?B?MGJTVEloVGFOSVp2S0lESksxZElraVFOUFF4N3NXSXJ0dE1hdGU0dmY1cldQ?=
 =?utf-8?B?QUcydnRraXBydEFXTGt3TGZzaXRpR3FmbnhBVlRUNlU4Rk1RN0lLeWpaU296?=
 =?utf-8?B?NVNyOVkwYTlId1hvb0JYSEoxMWpGVWl3REpwNjBwdTRzaU5CbHZqejVDd01Z?=
 =?utf-8?B?VVErQ3BnbnI1NTgwTkRHUE5pdTZMbzhQTllaNnhnaW9HaGlqYlYwNzlwTVp3?=
 =?utf-8?B?QVNsWUFMV294UDZ4VUxiZUlseDRaRkVxL0V4VzVFSWd6K1Rqa0ZFcFgzMjhl?=
 =?utf-8?B?bVFpS1BJU1poYU01eHlFblBVZEpZMHBSN2JCT0JNZEdXdUgwRkkvdVF1eDRI?=
 =?utf-8?B?MS9XYm9VZXBQYjRQdjZMNDU2bnNLTTN2SnA4dkdIV3BMT3BuQSs3QkpDQ28r?=
 =?utf-8?B?N21YeUswd1BRUjZBUDFmem8xNkMzY0RyUzVtaGVvOEhuNTZmOWFhWGQwM0lO?=
 =?utf-8?B?bm9sWU5GQ2xLemxGdTh1b2JaM3ZUdy9CNWJLY3RDVkIzNUw1NG1PbFJSU25W?=
 =?utf-8?B?bmdMNTh4eEJERWFjUHVBeW9rcEZ6MEhsQW1VbWtVM3QvaUp0ZFFacU51SzVn?=
 =?utf-8?B?RHRCZXl3cHZiVUtsN1pnb0RGTk1tT3NyaUxNbGlQejRIYVJ1amNJQW16N1hR?=
 =?utf-8?B?S1dWMzkxY1lWUWxydHY3amRnTjEwMktzUXZodmt0Y3p0QzRncHlzNWlEdVRq?=
 =?utf-8?B?Y0tPYVlJQW1mdWRYVWtEMGdUU2o2MExaOTRyTlFmeXpvN3J3K0lVRk9iTG1u?=
 =?utf-8?B?cGlOSWZnMStqWXZGYVRxUUMzdUllMTVqQnBId0VtR0svZ3I5eWNIZmZzMzZz?=
 =?utf-8?B?elVidno5dmY2RUU5RW1wbU1mSEkvZWJJY0xja2l3VDZzSk1odUI3Smp5VTF2?=
 =?utf-8?B?ZmswSWlnU1FFdUZqTnVzM2NUVFlCbWdxUWo4dDZCZzljbFRwS0hUSmtnbWQr?=
 =?utf-8?B?V1A1L3JWN3Y4dk8xc2JybVkvYlprK1dTNDB6eVFPTzRJREZYb05jQkZBRHk4?=
 =?utf-8?B?UlhuWXlUOGpmcmlxOXFYVXhHVHdYKzFBOXROcDUvdEJyU1RFNk5DTTd1Z3Nl?=
 =?utf-8?B?cUJGS1d5MFdnSWdMYjA0NFRUZjZHeGF2bmVxQzdxZUp1bmFPSWJPejlGemE5?=
 =?utf-8?B?eVZQdHN1dS8xcjY1QXppakd0UXZHdk81aE1BRlpBVE1HakJPN25hZldVQkQw?=
 =?utf-8?B?YVphY1QweVRZV0FhL243ZEg2Y3o2YWx6YXRyWG1YeFYwVmJVT1JqOHMxWWJI?=
 =?utf-8?B?L0ZDQ0xhMkhldHhoWWl2cWxLWTVXOE56eWhUeEw3YjdmYWhrSDBMS01jSENj?=
 =?utf-8?B?ZHFsMTloVk0vVzByYitLMlBpbmJQK1hVZjFJZUxhQlY3U1E2anAwYjdpbWtC?=
 =?utf-8?B?bDh0MWlnbkhEQWlMenJsSzdrQXJyUlpGSUQ1OXBsY1d0alplQlZFd05WcmNU?=
 =?utf-8?B?V0VLa1ArSnU2dURJU1VuUHNyV3ZJb3B4NWkycHNnUlloRnJkSnVmKzA3Nmx6?=
 =?utf-8?B?RWlyc251YUxLa3ljV2pPR0czZVFLSmRqbkJMWDJGY2FZSVd4ei8zdXB5SlRP?=
 =?utf-8?B?OG9xTlVSSG1BU2hpTmRWdmRkWXBRKzhxZk5XRUVoQ0oxTElySzhvOCtrMVZy?=
 =?utf-8?B?K3lIRGxUMmp2ZkVuWU1BdXA2TzY4ekVncFg3bVEzanFHTGVhT3dteGtNVlU3?=
 =?utf-8?B?RGwvajJjeHFzWmREYjE3Uk5rbFMrQ1kwTGYyZGx2NzloZGh4Zmt0NFovUFJ5?=
 =?utf-8?Q?LDPtm9/NVZpThnrw=3D?=
X-Exchange-RoutingPolicyChecked: IlH9ttRncWJIYtSHaKFIgGHmJEGbdiyNEF+SiE464fFtctyKEMN9pWXOqQzjuq3YEOdB2wM8oX7xT5zM50FgmoD5tSr52bPkRPqLQdCHT6VjgnY1ysmsMXR49N5Ny6k4MN82Tx2TpSlG4+OUrQCiEE/TCvZyjBa3PQ8vIY0cEn/YeX1cvRpLszRX0dHcVr3gJC3h4HQdTd7LhgokIAEjUqY9VmirjdivruduA4ilUNjCc/rotoYA1qZS/aHa0MODpXbNvp643eRNIe2oZhVQtIjrSD4VEUV4a6zDjBoPxJ9fJVW7sRhMpTwabFssI14L8gmOzgVOoxWRZKqBDwygaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d592a165-8f2c-43b7-85cf-08df5b7e552a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:10:26.5376
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Pt8Tq03c6QdCUkEfPeGc21M+g04VH1yXO4PQoFP5obL52DVeh8xd6WD8tx0Fs1P1Fej/0EIYJuocWB8kWLE+hXw9SyywdHCny+o+T3nNQ/0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8307
X-OriginatorOrg: intel.com

mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:54 +0530]:
> From: Manish Honap <mhonap@nvidia.com>
> 
> Move the access loop into a static __vfio_pci_do_io_rw() that handles
> one contiguous span. vfio_pci_core_do_io_rw() calls it for the bytes
> around the excluded range and handles the range itself. With the loop
> split out, a list of excluded ranges changes only
> vfio_pci_core_do_io_rw().
> 
> No functional change.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_rdwr.c | 95 +++++++++++++++++++-------------
>  1 file changed, 58 insertions(+), 37 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 36ad643f7196..b5d54b818b29 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -126,68 +126,41 @@ VFIO_IORDWR(16)
>  VFIO_IORDWR(32)
>  VFIO_IORDWR(64)
>  
> -/*
> - * Read or write from an __iomem region (MMIO or I/O port) with an optional
> - * excluded range which is inaccessible.  The excluded range drops writes and
> - * fills reads with -1.  This is intended for handling MSI-X vector tables and
> - * leftover space for ROM BARs.
> - */
> -ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
> -			       void __iomem *io, char __user *buf,
> -			       loff_t off, size_t count,
> -			       const struct range *excluded, bool iswrite,
> -			       enum vfio_pci_io_width max_width)
> +/* Read or write a contiguous part of an __iomem region (MMIO or I/O port) */
> +static ssize_t __vfio_pci_do_io_rw(struct vfio_pci_core_device *vdev,
> +				   bool test_mem, void __iomem *io,
> +				   char __user *buf, loff_t off, size_t count,
> +				   bool iswrite, enum vfio_pci_io_width max_width)
>  {
> -	u64 x_start = excluded ? excluded->start : 0;
> -	u64 x_end = excluded ? excluded->end + 1 : 0;
>  	ssize_t done = 0;
>  	int ret;
>  
>  	while (count) {
> -		size_t fillable, filled;
> -
> -		if (off < x_start)
> -			fillable = min(count, (size_t)(x_start - off));
> -		else if (off >= x_end)
> -			fillable = count;
> -		else
> -			fillable = 0;
> +		size_t filled;
>  
> -		if (fillable >= 8 && !(off % 8) && max_width >= 8) {
> +		if (count >= 8 && !(off % 8) && max_width >= 8) {
>  			ret = vfio_pci_iordwr64(vdev, iswrite, test_mem,
>  						io, buf, off, &filled);
>  			if (ret)
>  				return ret;
>  
> -		} else if (fillable >= 4 && !(off % 4) && max_width >= 4) {
> +		} else if (count >= 4 && !(off % 4) && max_width >= 4) {
>  			ret = vfio_pci_iordwr32(vdev, iswrite, test_mem,
>  						io, buf, off, &filled);
>  			if (ret)
>  				return ret;
>  
> -		} else if (fillable >= 2 && !(off % 2) && max_width >= 2) {
> +		} else if (count >= 2 && !(off % 2) && max_width >= 2) {
>  			ret = vfio_pci_iordwr16(vdev, iswrite, test_mem,
>  						io, buf, off, &filled);
>  			if (ret)
>  				return ret;
>  
> -		} else if (fillable) {
> +		} else {
>  			ret = vfio_pci_iordwr8(vdev, iswrite, test_mem,
>  					       io, buf, off, &filled);
>  			if (ret)
>  				return ret;
> -
> -		} else {
> -			/* Fill reads with -1, drop writes */
> -			filled = min(count, (size_t)(x_end - off));
> -			if (!iswrite) {
> -				u8 val = 0xFF;
> -				size_t i;
> -
> -				for (i = 0; i < filled; i++)
> -					if (copy_to_user(buf + i, &val, 1))
> -						return -EFAULT;
> -			}
>  		}
>  
>  		count -= filled;
> @@ -198,6 +171,54 @@ ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  
>  	return done;
>  }
> +
> +/*
> + * Read or write from an __iomem region (MMIO or I/O port) with an optional
> + * excluded range which is inaccessible.  The excluded range drops writes and
> + * fills reads with -1.  This is intended for handling MSI-X vector tables and
> + * leftover space for ROM BARs.
> + */
> +ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
> +			       void __iomem *io, char __user *buf,
> +			       loff_t off, size_t count,
> +			       const struct range *excluded, bool iswrite,
> +			       enum vfio_pci_io_width max_width)
> +{
> +	u64 pos = off, end = off + count;
> +	ssize_t ret;
> +	size_t len;
> +
> +	if (excluded && excluded->start < end && excluded->end >= pos) {
> +		if (pos < excluded->start) {
> +			len = excluded->start - pos;
> +			ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf, pos,
> +						  len, iswrite, max_width);
> +			if (ret < 0)
> +				return ret;
> +			pos += len;
> +		}
> +
> +		len = min(end, excluded->end + 1) - pos;
> +		if (!iswrite) {
> +			u8 val = 0xFF;
> +			size_t i;
> +
> +			for (i = 0; i < len; i++)
> +				if (copy_to_user(buf + pos - off + i, &val, 1))
> +					return -EFAULT;
> +		}
> +		pos += len;
> +	}
> +
> +	if (pos < end) {
> +		ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf + pos - off,
> +					  pos, end - pos, iswrite, max_width);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return count;
> +}
>  EXPORT_SYMBOL_GPL(vfio_pci_core_do_io_rw);

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


>  
>  ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
> -- 
> 2.53.0
> 

-- 
