Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330196;
	b=EkbG9LOz4z4HFhV/TrnT5WqfoHRpFvGDoeTFy7IoWxfpdI3KguaMtaxo9t2bw7TJoFrA
	 ADgNFs3Hh3/qnOQBPsIkSp9J4wZgpkVzcf61wf/8K0LAVkfzyc/Qb5csz4UvZFSFZu2Hc
	 QrWDINQBPGdR1Y8QRAD9QsBtGrEuQceVTBdcc2LCGIy8gPAHms3srDDpspTQRIljjMHYb
	 cBdYKfI6grEiOdTB4ESyxP0sOzIR9GutQUZ+Jizl3j2PiMC9Rx0LykWEfE8gcju24APfg
	 uAxbrH+VD6+2e9t0sHEqGUOomXg/Q1m08fFw0kIUS9RgCz8w1rAFo+wv+tV0Kj3AQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330196;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tf5qARzbYESUlrEgTDFfIZmWTiiBmDXBBqPmmM/+77s=;
	b=Tl0hRUPsF/KwV7SPXTfKpZtdN1dxRD6Twmoc8UPmv5O+iUD/68dCpuEIFf/0y5IsKdSl
	 uMYQ4inugu2fsfODF67iJSJP71KfWwHIK6BRW48oeBlfIndFpmCFU6w+0Wx/5dv9xNYvX
	 aPHEfPO6TEwAj7VPofuVwPhyvlkK/RsJsgjCEZ+LCPvVvaZ/Sz1W/5EmqP4X4b16kZe0L
	 meOvqZc9rX0UqstylbpFgsusd9CT72MgXOrjsJeVvbhs/7HSJBaH5r/wjmsUaI0xZjhQq
	 rtw/8lmTE2SzX5Ia1QyCAOAW6+Qf0jVIaJvTxdMwXop3792jwcR+ZiyeQN8N5odq94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyMZNuxS;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82507606A688
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82507606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=pyMZNuxS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=pyMZNuxSSQ2doYNNwWC+CHlBnaNbXR0EsgES0fO9WyYGKN3EMDxMFHaF0TCvfCrjCQ1JQMruYw/8e
	 Tcw0j9e+p5VsdG+v9bHl0dJOcm8Krqu+jdX1wvfjVz3u3p2pcH2ubztZHyPuG56Ly27vCSrKZz5/k/
	 T7gr4esoRtLYIezw=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b21150e17e-d3215;
	Tue, 15 Dec 2026 18:23:11 +0800 (CST)
X-RM-TRANSID:2ee36b21150e17e-d3215
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b21150b7ec-57de5;
	Tue, 15 Dec 2026 18:23:11 +0800 (CST)
X-RM-TRANSID:2ee56b21150b7ec-57de5
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	Amit Shah <amit@kernel.org>,
	Jia Jia <physicalmtea@gmail.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	"Jiaming Fan" <fan.jiaming@hotmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a failed restore
Date: Tue, 15 Dec 2026 18:23:08 +0800
Message-ID: <20261215102308.1054-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261215022235-mutt-send-email-mst@kernel.org>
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

Same bug as Jia Jia's April report and the variants in that thread:
freeze frees the virtqueues, and a failed restore or an unbind with a
port fd open leaves the ports with dangling pointers while the driver
stays bound.  v1 was an independent find -- Jiaming Fan's pointer
later in this thread was the first we saw of the April series.  I
won't post a v4.


