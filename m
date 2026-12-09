Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808907;
	b=t7YpYAXdd6r2EN/gPYhoeKUYqrfpq+JpIfnZEkOUqmF6X4yJueshPFItdOrHdYkHMrgN
	 JYSTMyXbzGSsubLJrnZ/UvmC3Fc3ntCXQJ/1NvdsFaY3UT4hBSihwhEpmAKC+7d+HuNcM
	 BI1YJ7ZWz6TJZS7mrmIAycn47Pv4U74ZD7XT/DhcIAQ68NnhEDIDg5bLaJghBQxASEfk0
	 iipRAy8mIOf81NS7iEkVzsCsD5LeuUBfS1FDCwHnHtI1jcqfoMluHIE+HrGi577RAU3i5
	 SUDbPQu28FSnc+KNpkhcbWbvL4JnIYEB6QaWlCZlCPXWjZtBo9HmcoSnwOO/w5MBY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808907;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+a+evR/nr2TF4FwHuKFIw1Fz4xXnCzTInF5yH5oWjy8=;
	b=Jj39NPeRJDPaDhdq5fIwA+KO+KqTz1GvEKVep5VheeK6HkhqYWeSFIUJuiQN9WpaJkVt
	 t5LITHRxxBAi8Sg3CkckFDg/Gjph7OQ5Cbc+ya+ZHZ+r+b4tpj2jGx7SE4MUAZMzswnHV
	 aFUdVGqlCq458+oSlV8L33TJ5xPosc3Bwf1aph7rNPn/7uV2FuW1tpOIpf8xqsXf3LMMJ
	 7Qyt/Zc2MG++1puLoH3HW+vmv4fFjtaZBTUvCfPYBwddsvDLcBGbbSdONK7Uo6XrgNRbp
	 Mp665IXNr0sQa+8rztRjTaKwF2+7/MLJtmysvNP2l09JWEzOJhv/RNX6i/pknLJ1FvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxcWQqrQ;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F999606A32D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 09:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F999606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=AxcWQqrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=AxcWQqrQ8Kj/KSVDzwKTuZ7AEkNcPqlcoidxITEq1+FRXXVAeOl8SDZTx6x6awfF6uJ9AeyigvqVo
	 MvtzVvMKM53ur/VFtjNqWdNHWit9lWNlWSv4IS3x/mf6IfMAF/pShbZ29bY6OQJrRpB38GzBcvtc7/
	 liOqd4wPifisQAM0=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b1920c4ecf-ad7f8;
	Wed, 09 Dec 2026 17:35:00 +0800 (CST)
X-RM-TRANSID:2ee16b1920c4ecf-ad7f8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr08-12008 (RichMail) with SMTP id 2ee86b1920b994c-51c61;
	Wed, 09 Dec 2026 17:35:00 +0800 (CST)
X-RM-TRANSID:2ee86b1920b994c-51c61
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry cannot fix
Date: Wed,  9 Dec 2026 01:34:44 -0800
Message-ID: <20261209093448.5431-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207085801-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com> <20261207085801-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v2 is posted as a single patch (former 2/2):
https://lore.kernel.org/netdev/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com/

pw-bot: changes-requested


